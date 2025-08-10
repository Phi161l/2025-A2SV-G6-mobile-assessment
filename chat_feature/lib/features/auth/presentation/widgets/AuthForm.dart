import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/theme.dart';
import 'button.dart';
import 'logo.dart';
import 'input_fields.dart';

enum AuthMode { login, signup }

class AuthForm extends StatefulWidget {
  const AuthForm({
    super.key,
    required this.authMode,
    required this.onSwitchMode,
    required this.onSubmit,
    this.isLoading = false,
    this.showLogo = true, // new param
  });

  final AuthMode authMode;
  final VoidCallback onSwitchMode;
  final void Function(Map<String, String> formData) onSubmit;
  final bool isLoading;
  final bool showLogo;

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final _formKey = GlobalKey<FormState>();
  bool _termsAccepted = false;

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();

  void _handleSubmit() {
    final valid = _formKey.currentState?.validate() ?? false;
    if (!valid) return;

    if (widget.authMode == AuthMode.signup && !_termsAccepted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please accept the terms and conditions to sign up.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    _formKey.currentState?.save();
    final formData = {
      'email': _emailCtrl.text.trim(),
      'password': _passCtrl.text.trim(),
    };
    if (widget.authMode == AuthMode.signup) {
      formData['name'] = _nameCtrl.text.trim();
    }
    widget.onSubmit(formData);
  }

  @override
  Widget build(BuildContext context) {
    final isLogin = widget.authMode == AuthMode.login;
    final heading = isLogin ? 'Sign into your account' : 'Create your account';
    final btnText = isLogin ? 'SIGN IN' : 'SIGN UP';
    final prompt = isLogin ? "Don't have an account?" : 'Have an account?';
    final switchLabel = isLogin ? 'SIGN UP' : 'SIGN IN';

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Center(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Spacer(),
                          if (widget.showLogo)
                            const AppLogo(fontSize: 48, showBorder: true),
                          if (widget.showLogo)
                            const SizedBox(height: 30),
                          Text(heading, style: h1().copyWith(color: black())),
                          if (!isLogin)
                            AppTextField(
                              textController: _nameCtrl,
                              title: 'Name',
                              placeholder: 'ex: Jon Smith',
                              validate: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Please enter your name.';
                                }
                                return null;
                              },
                            ),
                          AppTextField(
                            textController: _emailCtrl,
                            title: 'Email',
                            placeholder: 'ex: jon.smith@email.com',
                            validate: (value) {
                              if (value == null ||
                                  value.trim().isEmpty ||
                                  !value.contains('@') ||
                                  !value.contains('.')) {
                                return 'Please enter a valid email address.';
                              }
                              return null;
                            },
                          ),
                          AppTextField(
                            textController: _passCtrl,
                            title: 'Password',
                            placeholder: '*********',
                            obscure: true,
                            validate: (value) {
                              if (value == null || value.trim().length < 6) {
                                return 'Password must be at least 6 characters long.';
                              }
                              return null;
                            },
                          ),
                          if (!isLogin)
                            AppTextField(
                              textController: _confirmPassCtrl,
                              title: 'Confirm Password',
                              placeholder: '*********',
                              obscure: true,
                              validate: (value) {
                                if (value != _passCtrl.text) {
                                  return 'Passwords do not match.';
                                }
                                return null;
                              },
                            ),
                          if (!isLogin) _termsCheckbox(),
                          const SizedBox(height: 20),
                          AppButton(
                            label: btnText,
                            loading: widget.isLoading,
                            onTap: _handleSubmit,
                          ),
                          const Spacer(),
                          _bottomText(prompt, switchLabel),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _termsCheckbox() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          Checkbox(
            value: _termsAccepted,
            onChanged: (val) {
              setState(() => _termsAccepted = val ?? false);
            },
            activeColor: primary(),
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(text: 'I understood the ', style: h5()),
                  TextSpan(
                    text: 'terms & policy.',
                    style: h5().copyWith(color: primary()),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomText(String text, String action) {
    return RichText(
      key: const Key('auth_form_bottom_text'),
      text: TextSpan(
        children: [
          TextSpan(text: text, style: h3()),
          TextSpan(
            recognizer: TapGestureRecognizer()..onTap = widget.onSwitchMode,
            text: action,
            style: h3().copyWith(color: primary()),
          ),
        ],
      ),
    );
  }
}
