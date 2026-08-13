import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CircularImage extends StatelessWidget {
  final double size;
  final Color borderColor;
  final Color outerBorderColor;
  final Widget child;
  final double borderWidth;
  final double outerBorderWidth;

  const CircularImage({
    super.key,
    required this.size,
    this.borderColor = AppColors.secondaryBlue,
    this.outerBorderColor = AppColors.white,
    this.borderWidth = 4,
    this.outerBorderWidth = 2,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size + (borderWidth * 2) + (outerBorderWidth * 2),
      height: size + (borderWidth * 2) + (outerBorderWidth * 2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: outerBorderColor,
          width: outerBorderWidth,
        ),
      ),
      padding: EdgeInsets.all(outerBorderWidth),
      child: Container(
        width: size + (borderWidth * 2),
        height: size + (borderWidth * 2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: borderColor,
            width: borderWidth,
          ),
        ),
        padding: EdgeInsets.all(borderWidth),
        child: ClipOval(child: child),
      ),
    );
  }
}
