import 'package:flutter/material.dart';
import 'package:product_webapp/core/widgets/responsive_widget.dart';
import 'package:product_webapp/features/auth/presentation/view/signup/signup_screen_mobile.dart';
import 'package:product_webapp/features/auth/presentation/view/signup/signup_web.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveScreen(
      mobileLayout: SignupScreenMobile(),
      desktopLayout: SignupWeb(),
    );
  }
}