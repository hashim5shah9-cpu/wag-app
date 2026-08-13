import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/contact_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/decorative_background.dart';
import '../utils/launch_helper.dart';
import 'enrollment_screen.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return DecorativeBackground(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 50, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'CONTACT US',
                    style: TextStyle(
                      fontFamily: 'Oswald',
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: AppColors.white,
                      letterSpacing: 3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Get in touch with us today',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.white.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 50,
                    height: 3,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.secondaryBlue, AppColors.accentBlue],
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // GET IN TOUCH section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.secondaryBlue.withOpacity(0.12),
                      AppColors.secondaryBlue.withOpacity(0.04),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.secondaryBlue.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    const Text(
                      'GET IN TOUCH',
                      style: TextStyle(
                        fontFamily: 'Oswald',
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.white,
                        letterSpacing: 3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 50,
                      height: 3,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            AppColors.secondaryBlue,
                            AppColors.accentBlue,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // CEO
            ContactCard(
              title: 'C.E.O',
              value: 'HASSAN LATIF',
              icon: Icons.person,
              onTap: () {},
            ),

            // Phone numbers
            ContactCard(
              title: 'ENROLL TODAY',
              value: '+92 304 9219223',
              icon: Icons.phone,
              showAction: true,
              onTap: () => LaunchHelper.callNumber('+923049219223'),
            ),

            ContactCard(
              title: 'ENROLL TODAY',
              value: '+92 312 5638049',
              icon: Icons.phone,
              showAction: true,
              onTap: () => LaunchHelper.callNumber('+923125638049'),
            ),

            // Address
            ContactCard(
              title: 'FIND US',
              value:
                  'WAG IT Institute, Husnain Plaza 1st Floor, Kuri Road, Rawalpindi, Pakistan',
              icon: Icons.location_on,
              showAction: true,
              onTap: () => LaunchHelper.openMaps(
                  'WAG IT Institute, Husnain Plaza 1st Floor, Kuri Road, Rawalpindi, Pakistan'),
            ),

            const SizedBox(height: 20),

            // Action buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  PrimaryButton(
                    text: 'CALL NOW',
                    icon: Icons.phone,
                    onPressed: () => LaunchHelper.callNumber('+923049219223'),
                  ),
                  const SizedBox(height: 12),
                  PrimaryButton(
                    text: 'WHATSAPP',
                    icon: Icons.message,
                    backgroundColor: const Color(0xFF25D366),
                    onPressed: () =>
                        LaunchHelper.openWhatsApp('+923049219223'),
                  ),
                  const SizedBox(height: 12),
                  PrimaryButton(
                    text: 'OPEN LOCATION',
                    icon: Icons.location_on,
                    isOutlined: true,
                    backgroundColor: AppColors.secondaryBlue,
                    onPressed: () => LaunchHelper.openMaps(
                        'WAG IT Institute, Husnain Plaza 1st Floor, Kuri Road, Rawalpindi, Pakistan'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Map placeholder
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                height: 180,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.secondaryBlue.withOpacity(0.15),
                      AppColors.secondaryBlue.withOpacity(0.05),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.secondaryBlue.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.map,
                      size: 50,
                      color: AppColors.secondaryBlue.withOpacity(0.4),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Husnain Plaza 1st Floor',
                      style: TextStyle(
                        fontFamily: 'Oswald',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white.withOpacity(0.7),
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Kuri Road, Rawalpindi',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.white.withOpacity(0.5),
                      ),
                    ),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: () => LaunchHelper.openMaps(
                          'WAG IT Institute, Husnain Plaza 1st Floor, Kuri Road, Rawalpindi, Pakistan'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.secondaryBlue.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AppColors.secondaryBlue.withOpacity(0.4),
                            width: 1,
                          ),
                        ),
                        child: const Text(
                          'OPEN IN GOOGLE MAPS',
                          style: TextStyle(
                            fontFamily: 'Oswald',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.secondaryBlue,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Office hours
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardDark,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.secondaryBlue.withOpacity(0.15),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'OFFICE HOURS',
                      style: TextStyle(
                        fontFamily: 'Oswald',
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.secondaryBlue,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildOfficeHour('Monday - Friday', '9:00 AM - 8:00 PM'),
                    _buildOfficeHour('Saturday', '9:00 AM - 6:00 PM'),
                    _buildOfficeHour('Sunday', 'Closed'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildOfficeHour(String day, String hours) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            day,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.white.withOpacity(0.8),
            ),
          ),
          Text(
            hours,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.white.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }
}
