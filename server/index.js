// CommonJS for maximum compatibility
const jsonServer = require("json-server");
const dotenv = require("dotenv");
const path = require("path");

dotenv.config();

const server = jsonServer.create();
const router = jsonServer.router(path.join(__dirname, "db.json"));
const middlewares = jsonServer.defaults();
const bodyParser = require("body-parser");

server.use(middlewares);
server.use(bodyParser.json());

// Basic login endpoint: POST /auth/login { email, password }
server.post("/auth/login", (req, res) => {
  const { email, password } = req.body;
  const db = router.db; // lowdb instance
  const user = db.get("users").find({ email, password }).value();

  if (user) {
    // in production you would return a token. For now we return user object
    const response = {
      success: true,
      user: { id: user.id, name: user.name, email: user.email }
    };
    return res.json(response);
  } else {
    return res.status(401).json({ success: false, message: "Invalid credentials" });
  }
});

// Optional signup handler: POST /auth/signup -> creates user in users collection
server.post("/auth/signup", (req, res) => {
  const { name, email, password } = req.body;
  if (!name || !email || !password) {
    return res.status(400).json({ success: false, message: "name, email, and password required" });
  }
  const db = router.db;
  const exists = db.get("users").find({ email }).value();
  if (exists) {
    return res.status(409).json({ success: false, message: "User already exists" });
  }
  const users = db.get("users");
  const newId = (users.value().reduce((max, u) => Math.max(max, u.id || 0), 0) || 0) + 1;
  const newUser = { id: newId, name, email, password };
  users.push(newUser).write();
  return res.status(201).json({ success: true, user: { id: newUser.id, name: newUser.name, email: newUser.email }});
});

// Mount json-server router for RESTful resources
server.use(router);

const PORT = process.env.PORT || 3000;
server.listen(PORT, () => {
  console.log(` JSON Server running on port ${PORT}`);
});
