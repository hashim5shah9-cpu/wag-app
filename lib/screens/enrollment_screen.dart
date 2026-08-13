import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../data/course_data.dart';
import '../widgets/primary_button.dart';
import '../widgets/decorative_background.dart';
import '../utils/launch_helper.dart';

class EnrollmentScreen extends StatefulWidget {
  final String? selectedCourse;

  const EnrollmentScreen({super.key, this.selectedCourse});

  @override
  State<EnrollmentScreen> createState() => _EnrollmentScreenState();
}

class _EnrollmentScreenState extends State<EnrollmentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _fatherNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  String? _selectedCourse;
  String? _selectedTiming;
  bool _isSubmitting = false;

  final List<String> _timings = [
    'Morning (9:00 AM - 12:00 PM)',
    'Afternoon (1:00 PM - 4:00 PM)',
    'Evening (5:00 PM - 8:00 PM)',
    'Weekend (Saturday - Sunday)',
  ];

  @override
  void initState() {
    super.initState();
    _selectedCourse = widget.selectedCourse;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _fatherNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isSubmitting = true);

      // Simulate submission
      Future.delayed(const Duration(seconds: 2), () {
        setState(() => _isSubmitting = false);
        _showSuccessDialog();
      });
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: AppColors.secondaryBlue.withOpacity(0.3),
            width: 1,
          ),
        ),
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: AppColors.secondaryBlue, size: 28),
            SizedBox(width: 10),
            Text(
              'SUCCESS!',
              style: TextStyle(
                fontFamily: 'Oswald',
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        content: const Text(
          'Your enrollment request has been submitted successfully! We will contact you shortly.',
          style: TextStyle(
            color: AppColors.white,
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _formKey.currentState?.reset();
              _nameController.clear();
              _fatherNameController.clear();
              _phoneController.clear();
              _emailController.clear();
              _messageController.clear();
              setState(() {
                _selectedCourse = null;
                _selectedTiming = null;
              });
            },
            child: const Text(
              'OK',
              style: TextStyle(
                color: AppColors.secondaryBlue,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: DecorativeBackground(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.cardDark,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.secondaryBlue.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: AppColors.white,
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'ENROLL NOW',
                        style: TextStyle(
                          fontFamily: 'Oswald',
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Title brush
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        AppColors.secondaryBlue,
                        AppColors.accentBlue,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'STUDENT ENROLLMENT FORM',
                    style: TextStyle(
                      fontFamily: 'Oswald',
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                      letterSpacing: 2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Form
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _buildTextField(
                        controller: _nameController,
                        label: 'Student Name',
                        icon: Icons.person,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter student name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        controller: _fatherNameController,
                        label: 'Father/Guardian Name',
                        icon: Icons.person_outline,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter guardian name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        controller: _phoneController,
                        label: 'Phone Number',
                        icon: Icons.phone,
                        keyboardType: TextInputType.phone,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter phone number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        controller: _emailController,
                        label: 'Email (Optional)',
                        icon: Icons.email,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 14),

                      // Course dropdown
                      _buildDropdownField(
                        value: _selectedCourse,
                        label: 'Select Course',
                        icon: Icons.school,
                        items: CourseData.courses.map((c) => c.title).toList(),
                        onChanged: (value) {
                          setState(() => _selectedCourse = value);
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select a course';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),

                      // Timing dropdown
                      _buildDropdownField(
                        value: _selectedTiming,
                        label: 'Preferred Class Timing',
                        icon: Icons.access_time,
                        items: _timings,
                        onChanged: (value) {
                          setState(() => _selectedTiming = value);
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select timing';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),

                      // Message
                      _buildTextField(
                        controller: _messageController,
                        label: 'Message (Optional)',
                        icon: Icons.message,
                        maxLines: 3,
                      ),

                      const SizedBox(height: 24),

                      // Submit button
                      _isSubmitting
                          ? const Center(
                              child: CircularProgressIndicator(
                                color: AppColors.secondaryBlue,
                              ),
                            )
                          : PrimaryButton(
                              text: 'SUBMIT ENROLLMENT',
                              icon: Icons.send,
                              onPressed: _submitForm,
                            ),

                      const SizedBox(height: 16),

                      // Call button
                      PrimaryButton(
                        text: 'CALL NOW',
                        icon: Icons.phone,
                        isOutlined: true,
                        backgroundColor: AppColors.secondaryBlue,
                        onPressed: () {
                          LaunchHelper.callNumber('+923049219223');
                        },
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.secondaryBlue.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        maxLines: maxLines,
        style: const TextStyle(
          color: AppColors.white,
          fontSize: 14,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: AppColors.white.withOpacity(0.6),
            fontSize: 14,
          ),
          prefixIcon: Icon(
            icon,
            color: AppColors.secondaryBlue.withOpacity(0.7),
            size: 20,
          ),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required String? value,
    required String label,
    required IconData icon,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.secondaryBlue.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        validator: validator,
        dropdownColor: AppColors.cardDark,
        icon: Icon(
          Icons.arrow_drop_down,
          color: AppColors.secondaryBlue,
        ),
        style: const TextStyle(
          color: AppColors.white,
          fontSize: 14,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: AppColors.white.withOpacity(0.6),
            fontSize: 14,
          ),
          prefixIcon: Icon(
            icon,
            color: AppColors.secondaryBlue.withOpacity(0.7),
            size: 20,
          ),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        items: items.map((item) {
          return DropdownMenuItem(
            value: item,
            child: Text(
              item,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 13,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
