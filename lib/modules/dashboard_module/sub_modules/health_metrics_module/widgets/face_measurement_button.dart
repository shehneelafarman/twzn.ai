import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';

class FaceMeasurementButton extends StatelessWidget {
  const FaceMeasurementButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Show the dialog when button is pressed
          showDialog(
            context: Get.context!, // or context inside build
            builder: (BuildContext context) {
              return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: SizedBox(
                  child: Padding(
                    padding: EdgeInsets.all(20.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Face Measurement",
                          style: AppTextStyles.title.copyWith(
                            fontSize: 18.sp,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          "Choose an option",
                          style: AppTextStyles.body.copyWith(
                            fontSize: 14.sp,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 24.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: TextButton(
                                onPressed: () {
                                  // Handle Take Photo
                                  Navigator.pop(context);
                                },
                                child: Text(
                                  "TAKE PHOTO",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.darkPrimary,
                                  ),
                                ),
                              ),
                            ),
                            // SizedBox(width: 5.w),
                            Expanded(
                              child: TextButton(
                                onPressed: () {
                                  // Handle Choose from Gallery
                                  Navigator.pop(context);
                                },
                                child: Text(
                                  "CHOOSE FROM GALLERY",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.darkPrimary,
                                  ),
                                ),
                              ),
                            ),
                            // SizedBox(width: 5.w),
                            Expanded(
                              child: TextButton(
                                onPressed: () {
                                  Navigator.pop(context); // Close dialog
                                },
                                child: Text(
                                  "CANCEL",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.darkPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          backgroundColor: AppColors.success,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Text(
          "Face Measurement",
          style: AppTextStyles.bodySemibold.copyWith(color: AppColors.darkText),
        ),
      ),
    );
  }
}
