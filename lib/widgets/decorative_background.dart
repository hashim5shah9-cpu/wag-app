import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class DecorativeBackground extends StatelessWidget {
  final Widget child;

  const DecorativeBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        // Main background
        Container(
          width: double.infinity,
          height: double.infinity,
          color: AppColors.primaryDark,
        ),
        // Top-right circle
        Positioned(
          top: -80,
          right: -60,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.secondaryBlue.withOpacity(0.05),
              border: Border.all(
                color: AppColors.secondaryBlue.withOpacity(0.08),
                width: 2,
              ),
            ),
          ),
        ),
        // Bottom-left circle
        Positioned(
          bottom: -40,
          left: -40,
          child: Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.secondaryBlue.withOpacity(0.03),
              border: Border.all(
                color: AppColors.secondaryBlue.withOpacity(0.06),
                width: 1,
              ),
            ),
          ),
        ),
        // Subtle laptop icon
        Positioned(
          top: size.height * 0.3,
          right: 20,
          child: Icon(
            Icons.laptop_mac,
            size: 120,
            color: AppColors.secondaryBlue.withOpacity(0.03),
          ),
        ),
        // Circuit pattern dots
        ...List.generate(6, (index) {
          return Positioned(
            top: 50 + (index * 60.0),
            left: 10 + (index.isEven ? 0 : 20),
            child: Container(
              width: 4,
              height: 4,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.secondaryBlue.withOpacity(0.1),
              ),
            ),
          );
        }),
        // Child content
        child,
      ],
    );
  }
}
