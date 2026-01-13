import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/widgets/prescription_details_dialog.dart';
import '../models/prescription_request_model.dart';

class PrescriptionCard extends StatelessWidget {
  final PrescriptionRequestModel item;
  final ThemeController themeController = Get.find();

  PrescriptionCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    // Only two statuses now
    Color statusColor = item.status == 'Active'
        ? AppColors.success
        : AppColors.darkPrimary;

    return GestureDetector(
      onTap: () {
        // Open dialog when tapped
        showDialog(
          context: context,
          builder: (_) => PrescriptionDetailsDialog(item: item),
        );
      },
      child: Card(
        color: themeController.surface,
        margin: EdgeInsets.symmetric(vertical: 8.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item.medicationName,
                    style: AppTextStyles.subtitle.copyWith(
                      color: themeController.text,
                    ),
                  ),

                  Text(
                    ' ${item.status}',
                    style: AppTextStyles.body.copyWith(
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4.h),
              Row(
                children: [
                  Text(
                    'Dosage:',
                    style: AppTextStyles.caption.copyWith(
                      color: themeController.text,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    item.dosage,
                    style: AppTextStyles.caption.copyWith(
                      color: themeController.text,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    'Quantity:',
                    style: AppTextStyles.caption.copyWith(
                      color: themeController.text,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    item.quantity,
                    style: AppTextStyles.caption.copyWith(
                      color: themeController.text,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    'Refills:',
                    style: AppTextStyles.caption.copyWith(
                      color: themeController.text,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    item.refills,
                    style: AppTextStyles.caption.copyWith(
                      color: themeController.text,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    'Doctor:',
                    style: AppTextStyles.caption.copyWith(
                      color: themeController.text,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    item.doctorName,
                    style: AppTextStyles.caption.copyWith(
                      color: themeController.text,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    item.createdDate,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.darkTextSecondary,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
