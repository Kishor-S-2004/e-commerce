import 'package:flutter/material.dart';
import 'package:product_webapp/core/theme/app_colors.dart';
import 'package:product_webapp/core/widgets/hexashop_footer.dart';
import 'package:product_webapp/features/auth/presentation/view/login/widgets/login_form.dart';
import 'package:product_webapp/features/auth/presentation/view/signup/widget/signup_form.dart';

class SignupWeb extends StatelessWidget {
  const SignupWeb({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 60,),
        Expanded(
          child: SingleChildScrollView(
            child: Container(
              width: double.infinity,
              color: AppColors.white,
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 56),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: _buildLoginSection(),
                      ),
                      const SizedBox(width: 48),
            
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),

      ],
    );
  }

  Widget _buildLoginSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Create an account',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 32,
            fontWeight: FontWeight.w800,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Join Hexashop today! Fill in your details below to create your account.',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 15,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 32),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: AppColors.formBackground,
            borderRadius: BorderRadius.circular(6),
          ),
          child: const SignupForm(),
        ),
      ],
    );
  }
}
