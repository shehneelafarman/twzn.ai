import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class BulletPoints extends StatelessWidget {
  final String text;

  BulletPoints({super.key, required this.text});
  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 5.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            " • ",
            style: AppTextStyles.caption.copyWith(
              color: themeController.textSecondary,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.caption.copyWith(
                color: themeController.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
