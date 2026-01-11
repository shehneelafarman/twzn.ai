import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/auth_module/controllers/auth_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/coach_module/controllers/coach_chat_controller.dart';

class CoachScreen extends StatelessWidget {
  CoachScreen({super.key});

  final ThemeController themeController = Get.find();
  final TextEditingController inputController = TextEditingController();
  final CoachChatController chatController = Get.find();
  final AuthController authCtrl = Get.find();

  final ScrollController scrollController = ScrollController();

  final List<String> cardTitles = [
    "Insights",
    "Workout",
    "Nutrition",
    "Motivation",
  ];

  void _sendMessage(BuildContext context) {
    final text = inputController.text.trim();
    if (text.isEmpty) return;

    // Hide keyboard
    FocusScope.of(context).unfocus();

    // Send message
    chatController.sendUserMessage(text);
    inputController.clear();

    // Scroll to bottom after UI updates
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Scroll to bottom on first build
    _scrollToBottom();

    return Scaffold(
      backgroundColor: themeController.background,
      body: Stack(
        children: [
          CustomScrollView(
            controller: scrollController,
            slivers: [
              SliverAppBar(
                backgroundColor: themeController.background,
                automaticallyImplyLeading: false,
                pinned: true,
                elevation: 0,
                scrolledUnderElevation: 0,
                toolbarHeight: 450.h,
                bottom: PreferredSize(
                  preferredSize: Size.fromHeight(1),
                  child: Container(
                    height: 1,
                    color: themeController.textSecondary.withOpacity(0.5),
                  ),
                ),
                flexibleSpace: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 12.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              FontAwesomeIcons.robot,
                              color: themeController.primary,
                            ),
                            SizedBox(width: 10.w),
                            Text(
                              'TWZN Coach',
                              style: AppTextStyles.title.copyWith(
                                color: themeController.text,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'Your personalized fitness companion',
                          style: AppTextStyles.body.copyWith(
                            color: themeController.textSecondary,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        SizedBox(
                          height: 300.h,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: cardTitles.length,
                            separatorBuilder: (_, __) => SizedBox(width: 10.w),
                            itemBuilder: (context, index) {
                              return Container(
                                width: 110.w,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 10.h,
                                ),
                                decoration: BoxDecoration(
                                  color: themeController.surface,
                                  borderRadius: BorderRadius.circular(25.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.08),
                                      blurRadius: 2,
                                      spreadRadius: 1,
                                      offset: Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    cardTitles[index],
                                    style: TextStyle(
                                      color: themeController.text,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.only(
                  left: 16.w,
                  right: 16.w,
                  top: 16.h,
                  bottom: 116.h,
                ),
                sliver: SliverToBoxAdapter(
                  child: Obx(() {
                    final user = authCtrl.userModel.value;
                    String avatarLetter = 'U';
                    if (user != null && user.firstName.isNotEmpty) {
                      avatarLetter = user.firstName[0].toUpperCase();
                    }

                    // Scroll to bottom whenever messages update
                    _scrollToBottom();

                    return Column(
                      children: chatController.messages.map((message) {
                        final isUser = message.role == 'user';
                        return Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: Align(
                            alignment: isUser
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (!isUser)
                                  Icon(
                                    FontAwesomeIcons.robot,
                                    color: AppColors.darkPrimary,
                                  ),
                                if (!isUser) SizedBox(width: 10.w),
                                Column(
                                  crossAxisAlignment: isUser
                                      ? CrossAxisAlignment.end
                                      : CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      constraints: BoxConstraints(
                                        maxWidth: 290.w,
                                      ),
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 16.w,
                                        vertical: 12.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isUser
                                            ? AppColors.darkPrimary
                                                .withOpacity(0.9)
                                            : Colors.grey.shade300,
                                        borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(16.r),
                                          bottomRight: Radius.circular(16.r),
                                          topLeft: Radius.circular(
                                              isUser ? 16.r : 0),
                                          topRight: Radius.circular(
                                              isUser ? 0 : 16.r),
                                        ),
                                      ),
                                      child: Text(
                                        message.content,
                                        style: TextStyle(
                                          color: isUser
                                              ? Colors.white
                                              : Colors.black87,
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      "${message.createdAt.hour}:${message.createdAt.minute.toString().padLeft(2, '0')}",
                                      style: TextStyle(
                                        fontSize: 10.sp,
                                        color: AppColors.darkTextSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                                if (isUser) SizedBox(width: 10.w),
                                if (isUser)
                                  CircleAvatar(
                                    radius: 20.r,
                                    backgroundColor: AppColors.darkTextSecondary,
                                    child: Text(
                                      avatarLetter,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  }),
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 100.h,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: themeController.background,
                border: Border(
                  top: BorderSide(
                    color: themeController.textSecondary.withOpacity(0.5),
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: themeController.surface,
                        borderRadius: BorderRadius.circular(35.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.12),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: inputController,
                        style: TextStyle(color: themeController.text),
                        decoration: InputDecoration(
                          hintText: 'Ask me anything...',
                          hintStyle: TextStyle(
                            color: themeController.textSecondary,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(35.r),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: themeController.surface,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 14.h,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  ElevatedButton(
                    onPressed: () => _sendMessage(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.darkPrimary,
                      padding: EdgeInsets.symmetric(
                        horizontal: 18.w,
                        vertical: 14.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                    ),
                    child: Text(
                      "Send",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
