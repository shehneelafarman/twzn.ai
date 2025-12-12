import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WorkoutStartButton extends StatelessWidget {
  final VoidCallback onPressed;
  const WorkoutStartButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 55.h, 
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF7F50), Color(0xFFDC143C)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20.r), 
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            offset: Offset(0, 4),
            blurRadius: 8,
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(32.r),
          onTap: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.play_arrow_outlined,
                color: Colors.white,
                size: 28.sp, 
              ),
              SizedBox(width: 8.w),
              Text(
                'START WORKOUT',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20.sp, 
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.sp, 
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
