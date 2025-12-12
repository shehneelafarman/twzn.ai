import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckboxWidget extends StatelessWidget {
  final String text;

  const CheckboxWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade600),
          ),

          Container(
            width: 32.w,
            height: 32.w,
            decoration: BoxDecoration(shape: BoxShape.circle),
            child: Icon(
              Icons.circle_outlined,
              size: 22.sp,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }
}
