import 'package:animated_emoji/animated_emoji.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class EmojiContainer extends StatelessWidget {
  final AnimatedEmoji emoji;
  final String value;
  final VoidCallback? onTap;

  EmojiContainer({
    super.key,
    required this.emoji,
    required this.value,
    this.onTap,
  });

  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          emoji,
          const SizedBox(height: 6),
          Text(
            value,
            style: AppTextStyles.caption.copyWith(
              color: themeController.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
