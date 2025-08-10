import 'package:flutter/material.dart';

import '../../../../core/constants/theme.dart';

class AppTextField extends StatelessWidget {
  final String title;
  final String placeholder;
  final bool obscure;
  final TextEditingController textController;
  final String? Function(String?)? validate;

  const AppTextField({
    super.key,
    required this.title,
    required this.placeholder,
    required this.textController,
    this.obscure = false,
    this.validate,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: h3()),
          const SizedBox(height: 8),
          TextFormField(
            controller: textController,
            obscureText: obscure,
            validator: validate,
            decoration: InputDecoration(
              hintText: placeholder,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              hintStyle: h4(),
              fillColor: lightGrey(),
              filled: true,
            ),
          ),
        ],
      ),
    );
  }
}
