import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/models/prescription_request_model.dart';

class PrescriptionDetailsDialog extends StatelessWidget {
  final PrescriptionRequestModel item;
  final ThemeController themeController = Get.find();

  PrescriptionDetailsDialog({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      backgroundColor: themeController.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back button
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: Icon(Icons.arrow_back, color: themeController.text),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              SizedBox(height: 8.h),
              // Medication Name + Status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      item.medicationName,
                      style: AppTextStyles.title.copyWith(
                        color: themeController.text,
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        item.status,
                        style: AppTextStyles.body.copyWith(
                          color: item.status == 'Active'
                              ? AppColors.success
                              : Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        item.createdDate,
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.darkTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 5.h),

              _buildDetailRow('Dosage:', item.dosage),
              _buildDetailRow('Quantity:', item.quantity),
              _buildDetailRow('Refills:', item.refills),
              _buildDetailRow('Doctor:', item.doctorName),
              _buildDetailRow('Pharmacy:', item.pharmacyName),
              _buildDetailRow('Pharmacy Phone:', item.pharmacyPhone),
              _buildDetailRow('Pharmacy Address:', item.pharmacyAddress),
              _buildDetailRow('Notes:', item.additionalNotes),
              _buildDetailRow('Expiry Date:', item.prescriptionExpiryDate),

              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {Color? color}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          Text(
            '$label ',
            style: AppTextStyles.caption.copyWith(color: themeController.text),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.caption.copyWith(
                color: color ?? themeController.text,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
