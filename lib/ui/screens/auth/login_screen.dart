import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/simple_text_field.dart';
import '../../../services/api_client.dart';
import '../../../services/auth_service.dart';
import 'signup_screen.dart';
import '../dashboard/dashboard_screen.dart';
import '../../../models/user.dart';

// Provider for AuthService
final authServiceProvider = Provider<AuthService>(
  (ref) => AuthService(ApiClient()),
);

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});
  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final authService = ref.read(authServiceProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SimpleTextField(controller: _email, label: 'Email'),
                const SizedBox(height: 12),
                SimpleTextField(
                  controller: _password,
                  label: 'Password',
                  obscure: true,
                ),
                const SizedBox(height: 16),
                if (_error != null)
                  Text(_error!, style: const TextStyle(color: Colors.red)),
                const SizedBox(height: 8),
                _loading
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: () async {
                          setState(() {
                            _loading = true;
                            _error = null;
                          });
                          try {
                            final User? user = await authService.login(
                              _email.text.trim(),
                              _password.text,
                            );
                            if (user != null) {
                              if (!mounted) return;
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DashboardScreen(user: user),
                                ),
                              );
                            } else {
                              setState(() {
                                _error = 'Invalid credentials';
                              });
                            }
                          } catch (e) {
                            setState(() {
                              _error = 'Login failed';
                            });
                          } finally {
                            setState(() {
                              _loading = false;
                            });
                          }
                        },
                        child: const SizedBox(
                          width: 140,
                          child: Center(child: Text('Login')),
                        ),
                      ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SignupScreen()),
                  ),
                  child: const Text('Don\'t have account? Sign up'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
