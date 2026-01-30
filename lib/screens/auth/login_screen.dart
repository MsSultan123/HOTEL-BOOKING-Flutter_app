import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../state/auth_state.dart';
import '../../state/profile_state.dart';
import '../../widgets/primary_button.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const routeName = '/login';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _asAdmin = false;
  String _email = '';
  String _password = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Welcome back',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(
                  'Sign in to manage bookings, payments, and premium stays.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 28),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: const InputDecoration(labelText: 'Email'),
                        keyboardType: TextInputType.emailAddress,
                        onSaved: (value) => _email = value ?? '',
                        validator: (value) =>
                            value == null || value.isEmpty ? 'Enter email' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        decoration: const InputDecoration(labelText: 'Password'),
                        obscureText: true,
                        onSaved: (value) => _password = value ?? '',
                        validator: (value) =>
                            value == null || value.length < 4 ? 'Enter password' : null,
                      ),
                      const SizedBox(height: 12),
                      SwitchListTile.adaptive(
                        value: _asAdmin,
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Login as Admin'),
                        subtitle: const Text('Admin dashboard access'),
                        onChanged: (value) => setState(() => _asAdmin = value),
                      ),
                      const SizedBox(height: 20),
                      PrimaryButton(
                        label: 'Sign In',
                        onPressed: () {
                          if (!_formKey.currentState!.validate()) return;
                          _formKey.currentState!.save();
                          context.read<AuthState>().login(
                                email: _email,
                                password: _password,
                                asAdmin: _asAdmin,
                              );
                          final profileState = context.read<ProfileState>();
                          profileState.updateProfile(
                            context.read<AuthState>().currentUser,
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () => Navigator.pushNamed(
                            context, RegisterScreen.routeName),
                        child: const Text('Create new account'),
                      ),
                    ],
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
