
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_model/signup_view_model.dart';
import '../view_model/auth_view_model.dart';
import 'main_page.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SignupViewModel(),
      child: Consumer2<SignupViewModel, AuthViewModel>(
        builder: (context, vm, auth, _) {
          Future<void> submit() async {
            if (!vm.isValid) return;
            final ok = await vm.submit(auth);
            if (ok && context.mounted) {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const MainPage()),
                (r) => false,
              );
            }
          }

          return Scaffold(
            appBar: AppBar(title: const Text('Sign Up')),
            body: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextField(
                        decoration: InputDecoration(
                          labelText: 'Email',
                          errorText: vm.emailError,
                          helperText: vm.emailSuggestion,
                        ),
                        keyboardType: TextInputType.emailAddress,
                        onChanged: vm.onEmailChanged,
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        decoration: InputDecoration(
                          labelText: 'Password',
                          errorText: vm.passwordError,
                        ),
                        obscureText: true,
                        onChanged: vm.onPasswordChanged,
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        decoration: InputDecoration(
                          labelText: 'Confirm Password',
                          errorText: vm.confirmError,
                        ),
                        obscureText: true,
                        onChanged: vm.onConfirmChanged,
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: vm.busy || !vm.isValid ? null : submit,
                        child: vm.busy ? const CircularProgressIndicator() : const Text('Create account'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
