import 'package:flutter/material.dart';
import 'package:product_webapp/core/common/widgets/cart_icon_button.dart';
import 'package:product_webapp/core/common/widgets/logout_button.dart';
import 'package:product_webapp/core/theme/app_colors.dart';

class HomescreenMobile extends StatelessWidget {
  const HomescreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      appBar: AppBar(
        backgroundColor: AppColors.headerBackground,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        title: const Text('Hexashop'),
        actions: const [
          CartIconButton(),
          LogoutButton(),
        ],
      ),
      body: const Center(
        child: Text('Mobile homescreen'),
      ),
    );
  }
}