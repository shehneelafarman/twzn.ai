import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/controllers/request_prescription_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/models/prescription_request_model.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/widgets/input_field_widget.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/widgets/titled_container_widget.dart';

class RequestPrescriptionScreen extends StatelessWidget {
  RequestPrescriptionScreen({super.key});

  final ThemeController themeController = Get.find<ThemeController>();
  final RequestPrescriptionController prescriptionCtrl = Get.find();

  // === Medication Information Controllers ===
  final TextEditingController medicationNameCtrl = TextEditingController();
  final TextEditingController dosageCtrl = TextEditingController();
  final TextEditingController quantityCtrl = TextEditingController();
  final TextEditingController refillsCtrl = TextEditingController();

  // === Prescribing Doctor Controller ===
  final TextEditingController doctorNameCtrl = TextEditingController();

  // === Preferred Pharmacy Controllers ===
  final TextEditingController pharmacyNameCtrl = TextEditingController();
  final TextEditingController pharmacyPhoneCtrl = TextEditingController();
  final TextEditingController pharmacyAddressCtrl = TextEditingController();

  // === Additional Notes Controller ===
  final TextEditingController additionalNotesCtrl = TextEditingController();

  String capitalizeFirstLetter(String text) {
  if (text.isEmpty) return '';
  return text[0].toUpperCase() + text.substring(1);
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: themeController.background,
      appBar: AppBar(
        backgroundColor: themeController.background,
        automaticallyImplyLeading: false,
        title: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Request Prescription',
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === Medication Information ===
              TitledContainerWidget(
                title: "Medication Information",
                child: Column(
                  children: [
                    InputFieldWidget(
                      title: 'Medication Name *',
                      placeholder: 'e.g., Ozempic, Wegovy, Mounjaro',
                      controller: medicationNameCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                    SizedBox(height: 16.h),
                    InputFieldWidget(
                      title: 'Dosage *',
                      placeholder: 'e.g., 0.5mg, 1mg',
                      controller: dosageCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        Expanded(
                          child: InputFieldWidget(
                            title: 'Quantity',
                            placeholder: '30',
                            controller: quantityCtrl,
                            textColor: themeController.text,
                            placeholderColor: themeController.textSecondary,
                            backgroundColor: themeController.surface,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: InputFieldWidget(
                            title: 'Refills',
                            placeholder: '3',
                            controller: refillsCtrl,
                            textColor: themeController.text,
                            placeholderColor: themeController.textSecondary,
                            backgroundColor: themeController.surface,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 26.h),

              // === Prescribing Doctor ===
              TitledContainerWidget(
                title: "Prescribing Doctor",
                child: Column(
                  children: [
                    InputFieldWidget(
                      title: 'Doctor Name *',
                      placeholder: 'Dr. John Smith',
                      controller: doctorNameCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                  ],
                ),
              ),

              SizedBox(height: 26.h),

              // === Preferred Pharmacy ===
              TitledContainerWidget(
                title: "Preferred Pharmacy",
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InputFieldWidget(
                      title: 'Pharmacy Name',
                      placeholder: 'e.g., CVS, Walgreens',
                      controller: pharmacyNameCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                    SizedBox(height: 16.h),
                    InputFieldWidget(
                      title: 'Pharmacy Phone',
                      placeholder: '(555) 123-4567',
                      controller: pharmacyPhoneCtrl,
                      textColor: themeController.text,
                      placeholderColor: themeController.textSecondary,
                      backgroundColor: themeController.surface,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "Pharmacy Address",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: themeController.text,
                      ),
                    ),
                    TextField(
                      controller: pharmacyAddressCtrl,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: '123, Main St, City, State ZIP',
                        filled: true,
                        fillColor: themeController.surface,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade400),
                        ),
                        hintStyle: TextStyle(
                          color: themeController.textSecondary,
                        ),
                      ),
                      style: TextStyle(color: themeController.text),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 26.h),

              // === Additional Notes ===
              TitledContainerWidget(
                title: "Additional Notes",
                child: Column(
                  children: [
                    TextField(
                      controller: additionalNotesCtrl,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText:
                            'Any additional information or special instructions...',
                        filled: true,
                        fillColor: themeController.surface,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade400),
                        ),
                        hintStyle: TextStyle(
                          color: themeController.textSecondary,
                        ),
                      ),
                      style: TextStyle(color: themeController.text),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20.h),

              // Submit Request Button
              SizedBox(
                width: double.infinity,
                height: 48.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.darkPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  onPressed: () {
                    if (medicationNameCtrl.text.isEmpty ||
                        dosageCtrl.text.isEmpty ||
                        doctorNameCtrl.text.isEmpty) {
                      Get.snackbar(
                        'Required Fields',
                        'Please fill all required fields',
                        snackPosition: SnackPosition.BOTTOM,
                      );
                      return;
                    }

                    final model = PrescriptionRequestModel(
                       medicationName: capitalizeFirstLetter(medicationNameCtrl.text.trim()), 
                      dosage: dosageCtrl.text.trim(),
                      quantity: quantityCtrl.text.trim(),
                      refills: refillsCtrl.text.trim(),
                      doctorName: doctorNameCtrl.text.trim(),
                      pharmacyName: pharmacyNameCtrl.text.trim(),
                      pharmacyPhone: pharmacyPhoneCtrl.text.trim(),
                      pharmacyAddress: pharmacyAddressCtrl.text.trim(),
                      additionalNotes: additionalNotesCtrl.text.trim(),
                    );

                    prescriptionCtrl.submitPrescriptionRequest(model);
                  },

                  child: Text(
                    'Submit Request',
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
    );
  }
}
