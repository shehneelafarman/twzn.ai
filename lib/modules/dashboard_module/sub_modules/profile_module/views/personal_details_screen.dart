import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/auth_module/controllers/auth_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/auth_module/models/user_model.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/widgets/input_field_widget.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/widgets/personal_details_widget.dart';

class PersonalDetailsScreen extends StatelessWidget {
  PersonalDetailsScreen({super.key});

  final ThemeController themeController = Get.find();
  final AuthController authController = Get.find();

  // === Basic Information Controllers ===
  final TextEditingController firstNameCtrl = TextEditingController();
  final TextEditingController lastNameCtrl = TextEditingController();
  final TextEditingController dobCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();

  // === Insurance Information Controllers ===
  final TextEditingController insuranceProviderCtrl = TextEditingController();
  final TextEditingController policyNumberCtrl = TextEditingController();
  final TextEditingController groupNumberCtrl = TextEditingController();
  final TextEditingController memberIdCtrl = TextEditingController();
  final TextEditingController effectiveDateCtrl = TextEditingController();

  // === Emergency Contact Controllers ===
  final TextEditingController contactNameCtrl = TextEditingController();
  final TextEditingController relationshipCtrl = TextEditingController();
  final TextEditingController contactPhoneCtrl = TextEditingController();

  void _populateFields() {
    final user = authController.userModel.value;
    if (user == null) return;

    firstNameCtrl.text = user.firstName;
    lastNameCtrl.text = user.lastName;
    dobCtrl.text = user.dob;
    emailCtrl.text = user.email;
    phoneCtrl.text = user.phone;

    insuranceProviderCtrl.text = user.insuranceProvider;
    policyNumberCtrl.text = user.policyNumber;
    groupNumberCtrl.text = user.groupNumber;
    memberIdCtrl.text = user.memberId;
    effectiveDateCtrl.text = user.effectiveDate;

    contactNameCtrl.text = user.contactName;
    relationshipCtrl.text = user.relationship;
    contactPhoneCtrl.text = user.contactPhone;
  }

  @override
  Widget build(BuildContext context) {
    _populateFields();

    return Obx(
      () => Scaffold(
        backgroundColor: themeController.background,
        appBar: AppBar(
          backgroundColor: themeController.background,
          automaticallyImplyLeading: false,
          title: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Personal Details',
              style: AppTextStyles.title.copyWith(color: themeController.text),
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.close, size: 24.r, color: themeController.text),
              onPressed: () => Get.back(),
            ),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.all(20.w),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // === Basic Information ===
                PersonalDetailsWidget(
                  title: "Basic Information",
                  children: [
                    InputFieldWidget(
                      title: "First Name *",
                      placeholder: "Enter first name",
                      controller: firstNameCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                    SizedBox(height: 16.h),
                    InputFieldWidget(
                      title: "Last Name *",
                      placeholder: "Enter last name",
                      controller: lastNameCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                    SizedBox(height: 16.h),
                    InputFieldWidget(
                      title: "Date of Birth *",
                      placeholder: "MM/DD/YYYY",
                      controller: dobCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                    SizedBox(height: 16.h),
                    InputFieldWidget(
                      title: "Email *",
                      placeholder: "your.email@example.com",
                      controller: emailCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                    SizedBox(height: 16.h),
                    InputFieldWidget(
                      title: "Phone *",
                      placeholder: "(555) 123-4567",
                      controller: phoneCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                  ],
                ),

                SizedBox(height: 26.h),

                // === Insurance Information ===
                PersonalDetailsWidget(
                  title: "Insurance Information",
                  children: [
                    InputFieldWidget(
                      title: "Insurance Provider *",
                      placeholder: "e.g., Blue Cross Blue Shield",
                      controller: insuranceProviderCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                    SizedBox(height: 16.h),
                    InputFieldWidget(
                      title: "Policy/File Number *",
                      placeholder: "Enter policy number",
                      controller: policyNumberCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                    SizedBox(height: 16.h),
                    InputFieldWidget(
                      title: "Group Number",
                      placeholder: "Enter group number",
                      controller: groupNumberCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                    SizedBox(height: 16.h),
                    InputFieldWidget(
                      title: "Member ID",
                      placeholder: "Enter member ID",
                      controller: memberIdCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                    SizedBox(height: 16.h),
                    InputFieldWidget(
                      title: "Effective Date",
                      placeholder: "MM/DD/YYYY",
                      controller: effectiveDateCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                  ],
                ),

                SizedBox(height: 26.h),

                // === Emergency Contact ===
                PersonalDetailsWidget(
                  title: "Emergency Contact",
                  children: [
                    InputFieldWidget(
                      title: "Contact Name *",
                      placeholder: "Enter contact name",
                      controller: contactNameCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                    SizedBox(height: 16.h),
                    InputFieldWidget(
                      title: "Relationship *",
                      placeholder: "e.g., Spouse, Parent, Sibling",
                      controller: relationshipCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                    SizedBox(height: 16.h),
                    InputFieldWidget(
                      title: "Phone Number",
                      placeholder: "(555) 123-4567",
                      controller: contactPhoneCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                  ],
                ),

                SizedBox(height: 20.h),

                // === Save Button ===
                SizedBox(
                  width: double.infinity,
                  height: 48.h,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3B82F6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    onPressed: () {
                      if (firstNameCtrl.text.isEmpty ||
                          lastNameCtrl.text.isEmpty ||
                          dobCtrl.text.isEmpty ||
                          emailCtrl.text.isEmpty ||
                          phoneCtrl.text.isEmpty ||
                          insuranceProviderCtrl.text.isEmpty ||
                          policyNumberCtrl.text.isEmpty ||
                          contactNameCtrl.text.isEmpty ||
                          relationshipCtrl.text.isEmpty) {
                        Get.snackbar(
                          'Required Fields',
                          'Please fill all required fields',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                        return;
                      }

                      final existingUser = authController.userModel.value;
                      if (existingUser == null) return;

                      final updatedUser = UserModel(
                        uid: existingUser.uid,
                        email: emailCtrl.text.trim(),
                        createdAt: existingUser.createdAt,

                        height: existingUser.height,
                        weight: existingUser.weight,
                        waist: existingUser.waist,
                        age: existingUser.age,

                        firstName: firstNameCtrl.text.trim(),
                        lastName: lastNameCtrl.text.trim(),
                        dob: dobCtrl.text.trim(),
                        phone: phoneCtrl.text.trim(),

                        insuranceProvider: insuranceProviderCtrl.text.trim(),
                        policyNumber: policyNumberCtrl.text.trim(),
                        groupNumber: groupNumberCtrl.text.trim(),
                        memberId: memberIdCtrl.text.trim(),
                        effectiveDate: effectiveDateCtrl.text.trim(),

                        contactName: contactNameCtrl.text.trim(),
                        relationship: relationshipCtrl.text.trim(),
                        contactPhone: contactPhoneCtrl.text.trim(),
                      );

                      authController.updateUserDetails(updatedUser);
                    },
                    child: Text(
                      'Save Details',
                      style: AppTextStyles.caption.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 50.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
