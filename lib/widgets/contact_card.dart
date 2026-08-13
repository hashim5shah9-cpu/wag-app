import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ContactCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final VoidCallback? onTap;
  final bool showAction;

  const ContactCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.onTap,
    this.showAction = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.secondaryBlue.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            // Icon container
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.secondaryBlue.withOpacity(0.15),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.secondaryBlue.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Icon(
                icon,
                color: AppColors.secondaryBlue,
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.secondaryBlue,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (showAction)
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.secondaryBlue.withOpacity(0.5),
              ),
          ],
        ),
      ),
    );
  }
}
