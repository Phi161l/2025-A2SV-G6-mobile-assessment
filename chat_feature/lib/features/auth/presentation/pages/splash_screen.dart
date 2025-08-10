import 'package:flutter/material.dart';
import '../../../../core/constants/theme.dart';
import '../widgets/logo.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Stack(
          key: const Key('splash_screen_main_stack'),
          alignment: Alignment.center,
          children: [
            Image.asset(
              'images/smiley.png',
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            Container(
              key: const Key('gradient_overlay'),
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(gradient: gradientPrimary()),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const AppLogo(),
                Text('ECOMMERCE APP', style: name()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
