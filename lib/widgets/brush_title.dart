import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class BrushTitle extends StatelessWidget {
  final String title;
  final double fontSize;
  final Color? textColor;
  final Color? brushColor;
  final bool isPremium;

  const BrushTitle({
    super.key,
    required this.title,
    this.fontSize = 24,
    this.textColor,
    this.brushColor,
    this.isPremium = false,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final responsiveFontSize = screenWidth < 360 ? fontSize * 0.85 : fontSize;

    return Stack(
      children: [
        // Brush stroke background
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: CustomPaint(
            painter: BrushStrokePainter(
              color: brushColor ?? AppColors.brushBlue,
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Text(
                title,
                style: TextStyle(
                  fontFamily: 'Oswald',
                  fontSize: responsiveFontSize,
                  fontWeight: FontWeight.w800,
                  color: textColor ?? AppColors.white,
                  letterSpacing: 2.0,
                ),
                maxLines: 2,
                overflow: TextOverflow.visible,
              ),
            ),
          ),
        ),
        if (isPremium)
          Positioned(
            right: 16,
            top: 4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.gold,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'PREMIUM',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class BrushStrokePainter extends CustomPainter {
  final Color color;

  BrushStrokePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    final height = size.height;
    final width = size.width;

    path.moveTo(0, height * 0.2);
    path.quadraticBezierTo(width * 0.05, 0, width * 0.15, height * 0.1);
    path.lineTo(width * 0.85, height * 0.05);
    path.quadraticBezierTo(width, -height * 0.1, width, height * 0.15);
    path.lineTo(width, height * 0.85);
    path.quadraticBezierTo(width * 0.95, height * 1.1, width * 0.85, height * 0.9);
    path.lineTo(width * 0.15, height * 0.95);
    path.quadraticBezierTo(0, height * 1.1, 0, height * 0.8);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
