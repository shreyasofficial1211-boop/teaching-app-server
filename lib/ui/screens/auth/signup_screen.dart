import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../services/api_client.dart';
import '../../../services/auth_service.dart';
import '../../widgets/simple_text_field.dart';
import '../../../models/user.dart';
import '../dashboard/dashboard_screen.dart';

final authServiceProviderSignup = Provider<AuthService>(
  (ref) => AuthService(ApiClient()),
);

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});
  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final authService = ref.read(authServiceProviderSignup);
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SimpleTextField(controller: _name, label: 'Full Name'),
                const SizedBox(height: 12),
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
                _loading
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: () async {
                          setState(() {
                            _loading = true;
                            _error = null;
                          });
                          try {
                            final User? user = await authService.signup(
                              _name.text.trim(),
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
                                _error = 'Signup failed';
                              });
                            }
                          } catch (e) {
                            setState(() {
                              _error = 'Signup error';
                            });
                          } finally {
                            setState(() {
                              _loading = false;
                            });
                          }
                        },
                        child: const SizedBox(
                          width: 140,
                          child: Center(child: Text('Sign Up')),
                        ),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
