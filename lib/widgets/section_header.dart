import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool showDivider;
  final Color? titleColor;
  final Color? subtitleColor;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.showDivider = true,
    this.titleColor,
    this.subtitleColor,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmall = screenWidth < 360;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Oswald',
              fontSize: isSmall ? 20 : 24,
              fontWeight: FontWeight.w800,
              color: titleColor ?? AppColors.white,
              letterSpacing: 1.5,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: TextStyle(
                fontSize: 13,
                color: subtitleColor ?? AppColors.white.withOpacity(0.7),
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
          if (showDivider) ...[
            const SizedBox(height: 8),
            Container(
              width: 60,
              height: 3,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.secondaryBlue, AppColors.accentBlue],
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
