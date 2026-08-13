import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/circular_image.dart';
import '../widgets/section_header.dart';
import '../widgets/decorative_background.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmall = screenWidth < 360;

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
                    'ABOUT US',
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
                    'Learn about our mission and values',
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

            // Logo and name
            Center(
              child: Column(
                children: [
                  CircularImage(
                    size: 100,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.secondaryBlue,
                            AppColors.accentBlue,
                          ],
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'WAG',
                          style: TextStyle(
                            fontFamily: 'Oswald',
                            fontSize: 36,
                            fontWeight: FontWeight.w900,
                            color: AppColors.white,
                            letterSpacing: 3,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'WAG IT INSTITUTE',
                    style: TextStyle(
                      fontFamily: 'Oswald',
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppColors.white,
                      letterSpacing: 3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.secondaryBlue.withOpacity(0.5),
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'SINCE 2022',
                      style: TextStyle(
                        fontFamily: 'Oswald',
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.secondaryBlue,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '"Your Success Decision!"',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: AppColors.white.withOpacity(0.7),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // About description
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'WHO WE ARE',
                      style: TextStyle(
                        fontFamily: 'Oswald',
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.secondaryBlue,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'WAG IT Institute is a multi skills training institute. WAG provides high quality web development and graphic designing courses that enables newbies to learn new skills and grow there learning. WAG also provides basic and professional office courses, IT training solutions and beginner to advance web designing and graphic designing courses.',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.white.withOpacity(0.85),
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'You will be satisfied once you enter. Your one decision can make your life successful.',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.white.withOpacity(0.85),
                        height: 1.6,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Mission section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.cardDark,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.secondaryBlue.withOpacity(0.15),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.flag,
                          color: AppColors.secondaryBlue,
                          size: 22,
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'OUR MISSION',
                          style: TextStyle(
                            fontFamily: 'Oswald',
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'To empower students with practical IT skills that enable them to succeed in the digital world. We are committed to providing quality education, hands-on training, and career guidance that transforms beginners into professionals.',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.white.withOpacity(0.8),
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Key features
            const SectionHeader(
              title: 'WHAT WE OFFER',
              subtitle: 'Comprehensive IT education',
            ),

            _buildFeatureItem(
              context,
              Icons.code,
              'Web Development',
              'Complete web development from HTML to PHP & MySQL',
            ),
            _buildFeatureItem(
              context,
              Icons.palette,
              'Graphic Designing',
              'Professional design tools including Photoshop, Illustrator & CorelDRAW',
            ),
            _buildFeatureItem(
              context,
              Icons.computer,
              'Office Courses',
              'Basic to professional office applications training',
            ),
            _buildFeatureItem(
              context,
              Icons.school,
              'IT Training',
              'Comprehensive IT solutions and hardware training',
            ),
            _buildFeatureItem(
              context,
              Icons.work,
              'Freelancing',
              'Online earning and freelancing skills development',
            ),

            const SizedBox(height: 20),

            // Institute image placeholder
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                height: 200,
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
                      Icons.school,
                      size: 60,
                      color: AppColors.secondaryBlue.withOpacity(0.4),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'WAG IT INSTITUTE',
                      style: TextStyle(
                        fontFamily: 'Oswald',
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.secondaryBlue.withOpacity(0.6),
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Your Success Decision!',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.white.withOpacity(0.4),
                        fontStyle: FontStyle.italic,
                      ),
                    ),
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

  Widget _buildFeatureItem(
      BuildContext context, IconData icon, String title, String description) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmall = screenWidth < 360;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.secondaryBlue.withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.secondaryBlue.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: AppColors.secondaryBlue,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Oswald',
                    fontSize: isSmall ? 14 : 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: isSmall ? 11 : 12,
                    color: AppColors.white.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
