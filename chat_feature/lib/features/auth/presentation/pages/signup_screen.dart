import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/AuthForm.dart';
import '../widgets/logo.dart'; // for AppLogo
import 'login_screen.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is SignupFailedState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          } else if (state is SignedupState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Signup successful! Please log in.'),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginPage()),
            );
          }
        },
        child: Stack(
          children: [
            // Back arrow top left
            Positioned(
              top: 40,
              left: 10,
              child: GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                  );
                },
                child: const Text(
                  '<',
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Logo top right
            Positioned(
              top: 40,
              right: 10,
              child: const AppLogo(
                fontSize: 36, // slightly smaller than centered 48
                showBorder: true,
              ),
            ),

            // AuthForm without logo (showLogo: false)
            Padding(
              padding: const EdgeInsets.only(top: 100), // to avoid overlap with logo and arrow
              child: AuthForm(
                isLoading:
                    context.select((AuthBloc bloc) => bloc.state is SignupLoadingState),
                authMode: AuthMode.signup,
                showLogo: false,
                onSwitchMode: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                  );
                },
                onSubmit: (formData) {
                  final name = formData['name']!;
                  final email = formData['email']!;
                  final password = formData['password']!;
                  debugPrint('Signup with: $name, $email, $password');
                  context.read<AuthBloc>().add(
                    SignupEvent(name: name, email: email, password: password),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
