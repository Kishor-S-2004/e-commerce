import 'package:flutter/material.dart';
import 'package:product_webapp/core/common/widgets/cart_icon_button.dart';
import 'package:product_webapp/core/common/widgets/logout_button.dart';
import 'package:product_webapp/core/theme/app_colors.dart';
import 'package:product_webapp/core/widgets/hexashop_logo.dart';

class HexashopAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HexashopAppBar({super.key});

  static const _navLinks = [
    'Home',
    "Men's",
    "Women's",
    "Kid's",
    'About Us',
    'Contact Us',
  ];

  @override
  Size get preferredSize => const Size.fromHeight(84);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 84,
      backgroundColor: AppColors.headerBackground,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 48,
      title: const HexashopLogo(),
      actions: [
        ..._navLinks.map(_buildNavButton),
        const CartIconButton(),
        const LogoutButton(),
        const SizedBox(width: 24),
      ],
    );
  }

  Widget _buildNavButton(String link) {
    return TextButton(
      onPressed: () {},
      style: TextButton.styleFrom(
        foregroundColor: AppColors.textPrimary,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(
        link,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
