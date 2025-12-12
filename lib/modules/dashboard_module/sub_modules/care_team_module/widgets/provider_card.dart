import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget providerCard({
  required String imageUrl,
  required String name,
  required String title,
}) {
  return Container(
    padding: EdgeInsets.all(12.w),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12.r),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.2),
          blurRadius: 6,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(radius: 28.r, backgroundImage: NetworkImage(imageUrl)),
        SizedBox(height: 8.h),
        Text(
          name,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4.h),
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
        ),
        SizedBox(height: 8.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 84, 175, 250),
                  minimumSize: Size(double.infinity, 32.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                ),
                child: Text('Message', style: TextStyle(color: Colors.white)),
              ),
            ),
            SizedBox(width: 6.w),
            Container(
              height: 32.h,
              width: 32.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: const Color.fromARGB(255, 84, 175, 250),
                  width: 1
                ),
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: Icon(
                  Icons.phone_forwarded_rounded,
                  color: const Color.fromARGB(255, 84, 175, 250),
                  size: 18.sp,
                ),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
