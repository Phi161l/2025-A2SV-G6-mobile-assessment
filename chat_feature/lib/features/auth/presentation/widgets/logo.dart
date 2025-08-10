import 'package:flutter/material.dart';

import '../../../../core/constants/theme.dart';

class AppLogo extends StatelessWidget {
  final bool showBorder;
  final double fontSize;

  const AppLogo({
    super.key,
    this.showBorder = false,
    this.fontSize = 96,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: IntrinsicHeight(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: showBorder ? Border.all(width: 1, color: primary()) : null,
            color: white(),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3), // bolder shadow (darker)
                offset: const Offset(0, 5), // downwards shadow, slightly more offset
                blurRadius: 8,
                spreadRadius: 2,  // slightly bigger spread
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            'ECOM',
            style: logo(fontSize),
          ),
        ),
      ),
    );
  }
}
