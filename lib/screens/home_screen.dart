import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../data/course_data.dart';
import '../models/course.dart';
import '../widgets/brush_title.dart';
import '../widgets/course_card.dart';
import '../widgets/section_header.dart';
import '../widgets/primary_button.dart';
import '../widgets/circular_image.dart';
import '../widgets/decorative_background.dart';
import '../utils/launch_helper.dart';
import 'enrollment_screen.dart';
import 'course_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return DecorativeBackground(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TOP SECTION - Header with logo
            _buildHeaderSection(context),

            // HERO SECTION
            _buildHeroSection(context, screenWidth, screenHeight),

            // ABOUT WAG IT INSTITUTE
            _buildAboutSection(context, screenWidth),

            // FEATURED COURSES
            _buildFeaturedCoursesSection(context),

            // WHY CHOOSE WAG
            _buildWhyChooseSection(context, screenWidth),

            // ENROLLMENT CTA
            _buildEnrollCTA(context),

            // CONTACT CTA
            _buildContactCTA(context),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
      child: Column(
        children: [
          // Logo
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryDark,
              border: Border.all(
                color: AppColors.secondaryBlue,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.secondaryBlue.withOpacity(0.2),
                  blurRadius: 15,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Center(
              child: Text(
                'WAG',
                style: TextStyle(
                  fontFamily: 'Oswald',
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: AppColors.secondaryBlue,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'WAG IT INSTITUTE',
            style: TextStyle(
              fontFamily: 'Oswald',
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.white,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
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
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.secondaryBlue,
                letterSpacing: 2,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'YOUR ONE DECISION CAN MAKE YOUR LIFE SUCCESSFUL',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.white.withOpacity(0.6),
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection(
      BuildContext context, double screenWidth, double screenHeight) {
    final circleSize = screenWidth < 360
        ? 180.0
        : screenWidth < 400
            ? 200.0
            : 240.0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        children: [
          // Circular image
          CircularImage(
            size: circleSize,
            borderColor: AppColors.secondaryBlue,
            outerBorderColor: AppColors.white,
            borderWidth: 4,
            outerBorderWidth: 2,
            child: Container(
              width: circleSize,
              height: circleSize,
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
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    Icons.school,
                    size: circleSize * 0.4,
                    color: AppColors.white.withOpacity(0.9),
                  ),
                  Positioned(
                    bottom: circleSize * 0.15,
                    child: Icon(
                      Icons.computer,
                      size: circleSize * 0.2,
                      color: AppColors.white.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Main heading with brush stroke
          BrushTitle(
            title: 'YOUR\nSUCCESS\nDECISION!',
            fontSize: 28,
            brushColor: AppColors.secondaryBlue,
          ),

          const SizedBox(height: 8),

          // Institute tagline
          Text(
            '"Your Success Decision!"',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.white.withOpacity(0.8),
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection(BuildContext context, double screenWidth) {
    final isSmall = screenWidth < 360;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
          Text(
            'ABOUT WAG IT INSTITUTE',
            style: TextStyle(
              fontFamily: 'Oswald',
              fontSize: isSmall ? 18 : 20,
              fontWeight: FontWeight.w800,
              color: AppColors.white,
              letterSpacing: 2,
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
          const SizedBox(height: 12),
          Text(
            'WAG IT Institute is a multi skills training institute. WAG provides high quality web development and graphic designing courses that enables newbies to learn new skills and grow there learning. WAG also provides basic and professional office courses, IT training solutions and beginner to advance web designing and graphic designing courses. You will be satisfied once you enter. Your one decision can make your life successful.',
            style: TextStyle(
              fontSize: isSmall ? 13 : 14,
              color: AppColors.white.withOpacity(0.85),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedCoursesSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'FEATURED COURSES',
          subtitle: 'Explore our popular programs',
        ),
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: CourseData.featuredCourses.length,
            itemBuilder: (context, index) {
              final course = CourseData.featuredCourses[index];
              return _buildFeaturedCourseCard(context, course);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedCourseCard(BuildContext context, Course course) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CourseDetailScreen(course: course),
          ),
        );
      },
      child: Container(
        width: 200,
        margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.cardDark,
              AppColors.primaryDarkAlt,
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.secondaryBlue.withOpacity(0.25),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Course icon header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.secondaryBlue.withOpacity(0.2),
                    AppColors.secondaryBlue.withOpacity(0.05),
                  ],
                ),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  Text(course.icon, style: const TextStyle(fontSize: 28)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      course.title,
                      style: const TextStyle(
                        fontFamily: 'Oswald',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                        letterSpacing: 1.0,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),

            // Duration and fee
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.access_time,
                          size: 14, color: AppColors.secondaryBlue),
                      const SizedBox(width: 4),
                      Text(
                        course.duration,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.payments,
                          size: 14, color: AppColors.secondaryBlue),
                      const SizedBox(width: 4),
                      Text(
                        'Rs ${course.monthlyFee}/mo',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.secondaryBlue,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Text(
                        'VIEW COURSE',
                        style: TextStyle(
                          fontFamily: 'Oswald',
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWhyChooseSection(BuildContext context, double screenWidth) {
    final isSmall = screenWidth < 360;

    final reasons = [
      {
        'icon': Icons.star,
        'title': 'Expert Trainers',
        'desc': 'Learn from industry professionals',
      },
      {
        'icon': Icons.workspace_premium,
        'title': 'Certified Courses',
        'desc': 'Get certified upon completion',
      },
      {
        'icon': Icons.computer,
        'title': 'Hands-on Practice',
        'desc': 'Practical lab sessions included',
      },
      {
        'icon': Icons.trending_up,
        'title': 'Career Growth',
        'desc': 'Freelancing & job placement support',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'WHY CHOOSE WAG',
          subtitle: 'What makes us different',
        ),
        ...reasons.map((reason) => Container(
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
                      reason['icon'] as IconData,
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
                          reason['title'] as String,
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
                          reason['desc'] as String,
                          style: TextStyle(
                            fontSize: isSmall ? 11 : 12,
                            color: AppColors.white.withOpacity(0.65),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildEnrollCTA(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.secondaryBlue,
            AppColors.accentBlue,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondaryBlue.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'ENROLL TODAY',
            style: TextStyle(
              fontFamily: 'Oswald',
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColors.white,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Start your journey to success',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EnrollmentScreen(),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'EXPLORE COURSES',
                style: TextStyle(
                  fontFamily: 'Oswald',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.secondaryBlue,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCTA(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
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
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.white,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildContactAction(
                Icons.phone,
                'Call Now',
                () => LaunchHelper.callNumber('+923049219223'),
              ),
              const SizedBox(width: 16),
              _buildContactAction(
                Icons.message,
                'WhatsApp',
                () => LaunchHelper.openWhatsApp('+923049219223'),
              ),
              const SizedBox(width: 16),
              _buildContactAction(
                Icons.location_on,
                'Location',
                () => LaunchHelper.openMaps(
                    'WAG IT Institute, Husnain Plaza 1st Floor, Kuri Road, Rawalpindi, Pakistan'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContactAction(
      IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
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
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: AppColors.white.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}
