import 'package:flutter/material.dart';
import 'package:product_webapp/core/theme/app_colors.dart';
import 'package:product_webapp/core/widgets/hexashop_logo.dart';

class HexashopFooter extends StatelessWidget {
  const HexashopFooter({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: double.infinity,
          color: AppColors.footerBackground,
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 20 : 48,
            vertical: compact ? 32 : 48,
          ),
          child: compact ? _buildCompactContent() : _buildFullContent(),
        ),
        Container(
          width: double.infinity,
          color: AppColors.black,
          padding: const EdgeInsets.symmetric(vertical: 14),
          alignment: Alignment.center,
          child: Text(
            'Copyright © ${DateTime.now().year}',
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFullContent() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _contactColumn()),
        Expanded(child: _linkColumn('Shopping and Categories', _shoppingLinks)),
        Expanded(child: _linkColumn('Useful Links', _usefulLinks)),
        Expanded(child: _linkColumn('Help & Information', _helpLinks)),
      ],
    );
  }

  Widget _buildCompactContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const HexashopLogo(inverted: true),
        const SizedBox(height: 24),
        _contactColumn(),
        const SizedBox(height: 28),
        _linkColumn('Shopping and Categories', _shoppingLinks),
        const SizedBox(height: 24),
        _linkColumn('Useful Links', _usefulLinks),
        const SizedBox(height: 24),
        _linkColumn('Help & Information', _helpLinks),
      ],
    );
  }

  Widget _contactColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const HexashopLogo(inverted: true),
        const SizedBox(height: 20),
        _footerText('16501 Collins Ave, Sunny Isles Beach, FL 33160, United States'),
        const SizedBox(height: 8),
        _footerText('hexashop@company.com'),
        const SizedBox(height: 8),
        _footerText('010-020-0340'),
      ],
    );
  }

  Widget _linkColumn(String title, List<String> links) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        ...links.map(
          (link) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                foregroundColor: AppColors.textMuted,
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                alignment: Alignment.centerLeft,
              ),
              child: Text(
                link,
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _footerText(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.textMuted,
        fontSize: 14,
        height: 1.5,
      ),
    );
  }

  static const _shoppingLinks = [
    "Men's Shopping",
    "Women's Shopping",
    "Kid's Shopping",
  ];

  static const _usefulLinks = [
    'Homepage',
    'About Us',
    'Help',
    'Contact Us',
  ];

  static const _helpLinks = [
    "FAQ's",
    'Shipping',
    'Tracking Id',
  ];
}
