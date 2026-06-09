import 'package:flutter/material.dart';
import 'package:product_webapp/core/theme/app_colors.dart';
import 'package:product_webapp/core/widgets/hexashop_footer.dart';
import 'package:product_webapp/features/auth/presentation/view/login/widgets/login_form.dart';

class LoginScreenMobile extends StatelessWidget {
  const LoginScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 120,),
        Expanded(
          child: SingleChildScrollView(
            child: Container(
              width: double.infinity,
              color: AppColors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Login to Your Account',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Welcome back! Please enter your details to sign in.',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.formBackground,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const LoginForm(),
                  ),
                  
                ],
              ),
            ),
          ),
        ),

      ],
    );
  }
}
