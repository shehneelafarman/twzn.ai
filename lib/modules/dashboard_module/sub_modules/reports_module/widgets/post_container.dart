import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget postContainer({
  required String avatar,
  required String name,
  required String repliesCount,
  required String time,
  required String title,
  required String tags,
  required String comments,
}) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16.r),
      boxShadow: [
        BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
      ],
    ),
    padding: EdgeInsets.all(16.w),
    margin: EdgeInsets.only(bottom: 12.h),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Avatar
        Container(
          width: 40.w,
          height: 40.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [Colors.grey.shade200, Colors.grey.shade300],
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            avatar,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade700,
            ),
          ),
        ),

        SizedBox(width: 12.w),

        // Post Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 4.h),

              Text(
                title,
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 6.h),

              // Tags
              Wrap(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 2.h,
                    ),
                    child: Wrap(
                      children: [
                        Text("$repliesCount • $time •", style: TextStyle(color: Colors.grey),),
                        SizedBox(width: 6.w),
                        Text(
                          tags,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: const Color.fromARGB(255, 139, 199, 248),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 8.h),

              // Actions
              Row(
                children: [
                  _actionButton(
                    Icons.favorite_border,
                    const Color.fromARGB(255, 139, 199, 248),
                  ),
                  _actionButton(
                    Icons.chat_bubble_outline,
                    const Color.fromARGB(255, 139, 199, 248),
                  ),
                  _actionButton(
                    Icons.bookmark_border,
                    const Color.fromARGB(255, 139, 199, 248),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _actionButton(IconData icon, Color iconColor) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r)),
    child: Row(
      children: [Icon(icon, size: 22.sp, color: iconColor)],
    ),
  );
}
