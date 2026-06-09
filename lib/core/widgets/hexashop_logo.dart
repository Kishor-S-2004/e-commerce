import 'package:flutter/material.dart';
import 'package:product_webapp/core/theme/app_colors.dart';

class HexashopLogo extends StatelessWidget {
  const HexashopLogo({
    super.key,
    this.inverted = false,
    this.iconSize = 40,
  });

  final bool inverted;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final primary = inverted ? AppColors.white : AppColors.black;
    final onPrimary = inverted ? AppColors.black : AppColors.white;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomPaint(
          size: Size(iconSize, iconSize),
          painter: _HexagonPainter(
            fillColor: primary,
            letterColor: onPrimary,
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'HEXASHOP',
              style: TextStyle(
                color: primary,
                fontSize: iconSize * 0.45,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
                height: 1.1,
              ),
            ),
            Text(
              'ONLINE SHOPPING',
              style: TextStyle(
                color: inverted ? AppColors.textMuted : AppColors.textSecondary,
                fontSize: iconSize * 0.22,
                fontWeight: FontWeight.w400,
                letterSpacing: 0.8,
                height: 1.2,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _HexagonPainter extends CustomPainter {
  _HexagonPainter({required this.fillColor, required this.letterColor});

  final Color fillColor;
  final Color letterColor;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    final w = size.width;
    final h = size.height;
    path.moveTo(w * 0.5, 0);
    path.lineTo(w, h * 0.25);
    path.lineTo(w, h * 0.75);
    path.lineTo(w * 0.5, h);
    path.lineTo(0, h * 0.75);
    path.lineTo(0, h * 0.25);
    path.close();

    canvas.drawPath(path, Paint()..color = fillColor);

    final textPainter = TextPainter(
      text: TextSpan(
        text: 'H',
        style: TextStyle(
          color: letterColor,
          fontSize: size.width * 0.5,
          fontWeight: FontWeight.w800,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    textPainter.paint(
      canvas,
      Offset(
        (size.width - textPainter.width) / 2,
        (size.height - textPainter.height) / 2 - 1,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant _HexagonPainter oldDelegate) {
    return oldDelegate.fillColor != fillColor ||
        oldDelegate.letterColor != letterColor;
  }
}
