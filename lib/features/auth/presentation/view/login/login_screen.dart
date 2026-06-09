import 'package:flutter/material.dart';
import 'package:product_webapp/core/widgets/responsive_widget.dart';
import 'package:product_webapp/features/auth/presentation/view/login/login_screen_mobile.dart';
import 'package:product_webapp/features/auth/presentation/view/login/login_screen_web.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveScreen(
      showAppBar: false,
      mobileLayout: LoginScreenMobile(),
      desktopLayout: LoginScreenWeb(),
    );
  }
}
