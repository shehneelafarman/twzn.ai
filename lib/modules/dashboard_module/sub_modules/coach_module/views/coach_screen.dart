import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class CoachScreen extends StatelessWidget {
  CoachScreen({super.key});

  final ThemeController themeController = Get.find();
  final TextEditingController inputController = TextEditingController();

  final List<String> cardTitles = [
    "Insights",
    "Workout",
    "Nutrition",
    "Motivation",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: themeController.background,
      body: Stack(
        children: [
          // Scrollable content
          CustomScrollView(
            slivers: [
              SliverAppBar(
                backgroundColor: themeController.background,
                automaticallyImplyLeading: false,
                pinned: true,
                elevation: 0,
                scrolledUnderElevation: 0,
                toolbarHeight: 450.h,

                // 🔹 ADD THIS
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
                              'TWAZ Coach',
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

              // body section
              SliverPadding(
                padding: EdgeInsets.only(
                  left: 16.w,
                  right: 16.w,
                  top: 16.h,
                  bottom: 116.h, // space for bottom input
                ),
                sliver: SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 6.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          FontAwesomeIcons.robot,
                          color: themeController.primary,
                        ),
                        SizedBox(width: 15.w),
                        // Dummy received message
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                constraints: BoxConstraints(maxWidth: 300.w),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 12.h,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(16.r),
                                    topRight: Radius.circular(16.r),
                                    bottomRight: Radius.circular(16.r),
                                  ),
                                ),
                                child: Text(
                                  "Good Morning! I see you've maintained 85% medication adherence. Let's keep that momentum going!",
                                  style: AppTextStyles.caption.copyWith(
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(left: 10.w),
                                child: Text(
                                  "11:07 AM",
                                  style: TextStyle(fontSize: 10.sp, color: Colors.grey,),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          /// 🔹 FIXED BOTTOM INPUT
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 100.h,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: themeController.background,

                /// top border separator
                border: Border(
                  top: BorderSide(
                    color: themeController.textSecondary.withOpacity(0.5),
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  /// Input with shadow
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

                  /// Send button
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: themeController.primary,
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
