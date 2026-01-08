import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/auth_module/controllers/auth_controller.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final AuthController authController = Get.find();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();
  final waistController = TextEditingController();
  final ageController = TextEditingController();

  void _trySignup() {
    // Validation
    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text;
    String heightStr= heightController.text.trim();
    String weightStr = weightController.text.trim();
    String waistStr = waistController.text.trim();
    String ageStr = ageController.text.trim();

    if (name.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter your name',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error.withOpacity(0.7),
        colorText: Colors.white,
      );
      return;
    }

    if (email.isEmpty || !GetUtils.isEmail(email)) {
      Get.snackbar(
        'Error',
        'Please enter a valid email',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error.withOpacity(0.7),
        colorText: Colors.white,
      );
      return;
    }

    if (password.isEmpty || password.length < 6) {
      Get.snackbar(
        'Error',
        'Password must be at least 6 characters',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error.withOpacity(0.7),
        colorText: Colors.white,
      );
      return;
    }

    if (weightStr.isEmpty ||
        double.tryParse(weightStr) == null ||
        double.parse(weightStr) <= 0) {
      Get.snackbar(
        'Error',
        'Please enter a valid weight',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error.withOpacity(0.7),
        colorText: Colors.white,
      );
      return;
    }

    if (waistStr.isEmpty ||
        double.tryParse(waistStr) == null ||
        double.parse(waistStr) <= 0) {
      Get.snackbar(
        'Error',
        'Please enter a valid waist size',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error.withOpacity(0.7),
        colorText: Colors.white,
      );
      return;
    }

    if (ageStr.isEmpty ||
        int.tryParse(ageStr) == null ||
        int.parse(ageStr) <= 0) {
      Get.snackbar(
        'Error',
        'Please enter a valid age',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error.withOpacity(0.7),
        colorText: Colors.white,
      );
      return;
    }

    // All validations passed, call signup
    authController.signup(name, email, password, heightStr, weightStr, waistStr, ageStr);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 24.w),
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height - 48.h,
            ),
            child: IntrinsicHeight(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Create Account',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 30.h),

                  // Name
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: 'Name',
                      floatingLabelStyle: TextStyle(
                        color: AppColors.darkPrimary,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.darkTextSecondary,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.darkPrimary,
                          width: 1.5,
                        ),
                      ),
                      prefixIcon: const Icon(
                        Icons.person,
                        color: AppColors.darkPrimary,
                      ),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Email
                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      floatingLabelStyle: TextStyle(
                        color: AppColors.darkPrimary,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.darkTextSecondary,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.darkPrimary,
                          width: 1.5,
                        ),
                      ),
                      prefixIcon: const Icon(
                        Icons.email,
                        color: AppColors.darkPrimary,
                      ),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Password
                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      floatingLabelStyle: TextStyle(
                        color: AppColors.darkPrimary,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.darkTextSecondary,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.darkPrimary,
                          width: 1.5,
                        ),
                      ),
                      prefixIcon: const Icon(
                        Icons.lock,
                        color: AppColors.darkPrimary,
                      ),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Height
                  TextField(
                    controller: heightController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Height (cm)',
                      floatingLabelStyle: TextStyle(
                        color: AppColors.darkPrimary,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.darkTextSecondary,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.darkPrimary,
                          width: 1.5,
                        ),
                      ),
                      prefixIcon: const Icon(
                        Icons.height,
                        color: AppColors.darkPrimary,
                      ),
                    ),
                  ),
                  
                  SizedBox(height: 16.h),

                  // Weight
                  TextField(
                    controller: weightController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Weight (kg)',
                      floatingLabelStyle: TextStyle(
                        color: AppColors.darkPrimary,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.darkTextSecondary,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.darkPrimary,
                          width: 1.5,
                        ),
                      ),
                      prefixIcon: const Icon(
                        Icons.fitness_center,
                        color: AppColors.darkPrimary,
                      ),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Waist
                  TextField(
                    controller: waistController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Waist (cm)',
                      floatingLabelStyle: TextStyle(
                        color: AppColors.darkPrimary,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.darkTextSecondary,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.darkPrimary,
                          width: 1.5,
                        ),
                      ),
                      prefixIcon: const Icon(
                        Icons.accessibility_new,
                        color: AppColors.darkPrimary,
                      ),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Age
                  TextField(
                    controller: ageController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Age',
                      floatingLabelStyle: TextStyle(
                        color: AppColors.darkPrimary,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.darkTextSecondary,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.darkPrimary,
                          width: 1.5,
                        ),
                      ),
                      prefixIcon: const Icon(
                        Icons.calendar_today,
                        color: AppColors.darkPrimary,
                      ),
                    ),
                  ),

                  SizedBox(height: 30.h),

                  // Signup Button
                  Obx(
                    () => SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: authController.isLoading.value
                            ? null
                            : _trySignup,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.darkPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                        ),
                        child: authController.isLoading.value
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text(
                                'Sign Up',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Login Redirect
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Already have an account?",
                        style: TextStyle(color: Colors.black),
                      ),
                      TextButton(
                        onPressed: () => Get.back(),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.only(left: 3),
                          minimumSize: Size(0, 0),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          'Login',
                          style: TextStyle(
                            color: AppColors.darkPrimary,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
