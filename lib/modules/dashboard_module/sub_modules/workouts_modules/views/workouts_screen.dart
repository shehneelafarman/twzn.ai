import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/workouts_modules/widgets/workout_exercise_card.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/workouts_modules/widgets/workout_start_button.dart';

class WorkoutsScreen extends StatelessWidget {
  const WorkoutsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(180.h),
        child: Container(
          padding: EdgeInsets.only(
            top: 40.h,
            left: 20.w,
            right: 20.w,
            bottom: 16.h,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFF7F50), Color(0xFFDC143C)],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Badge
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  "BEGINNER PROGRAM",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              SizedBox(height: 10.h),

              /// Title
              Text(
                "Resistance Training",
                style: TextStyle(
                  fontSize: 26.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),

              /// Subtitle
              Text(
                "Full body strength training program",
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.orange.shade100,
                ),
              ),

              SizedBox(height: 10.h),

              /// Time + Intensity
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    color: Colors.orange.shade200,
                    size: 18.sp,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    "30 min",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  SizedBox(width: 20.w),

                  Icon(
                    Icons.local_fire_department,
                    color: Colors.orange.shade200,
                    size: 18.sp,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    "moderate",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(16.w),
                margin: EdgeInsets.only(bottom: 16.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title + Count Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Today's Progress",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade900,
                          ),
                        ),
                        Text(
                          "0/6",
                          style: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange.shade600,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 16.h),

                    // Progress Bar Background
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Container(
                        height: 12.h,
                        width: double.infinity,
                        color: Colors.grey.shade100,
                        child: Stack(
                          children: [
                            // Progress Fill
                            FractionallySizedBox(
                              widthFactor: 0.0, // progress (0% → 1.0)
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.orange.shade400,
                                      Colors.red.shade500,
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Text(
                "EXERCISES (6)",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade700,
                ),
              ),
              SizedBox(height: 10.h),

              WorkoutExerciseCard(
                number: "1",
                title: "Bodyweight Squats",
                subTitle: "3 sets × 12 reps",
                imageUrl:
                    "https://images.unsplash.com/photo-1574680096145-d05b474e2155?w=400&h=300&fit=crop",
                setTexts: [
                  "Set 1 • Rest: 60s",
                  "Set 2 • Rest: 60s",
                  "Set 3 • Rest: 60s",
                ],
              ),

              WorkoutExerciseCard(
                number: "2",
                title: "Push-ups (Modified)",
                subTitle: "3 sets × 9 reps",
                imageUrl:
                    "https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?w=400&h=300&fit=crop",
                setTexts: [
                  "Set 1 • Rest: 60s",
                  "Set 2 • Rest: 60s",
                  "Set 3 • Rest: 60s",
                ],
              ),

              WorkoutExerciseCard(
                number: "3",
                title: "Dumbbell Rows",
                subTitle: "3 sets × 10 reps",
                imageUrl:
                    "https://images.unsplash.com/photo-1581009146145-b5ef050c2e1e?w=400&h=300&fit=crop",
                setTexts: [
                  "Set 1 • Rest: 60s",
                  "Set 2 • Rest: 60s",
                  "Set 3 • Rest: 60s",
                ],
              ),

              WorkoutExerciseCard(
                number: "4",
                title: "Lunges",
                subTitle: "3 sets × 10 reps",
                imageUrl:
                    "https://images.unsplash.com/photo-1601422407692-ec4eeec1d9b3?auto=format&fit=crop&w=800&q=80",
                setTexts: [
                  "Set 1 • Rest: 60s",
                  "Set 2 • Rest: 60s",
                  "Set 3 • Rest: 60s",
                ],
              ),

              WorkoutExerciseCard(
                number: "5",
                title: "Plank Hold",
                subTitle: "3 sets × 30 reps",
                imageUrl:
                    "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=800&h=600&fit=crop",
                setTexts: [
                  "Set 1 • Rest: 60s",
                  "Set 2 • Rest: 60s",
                  "Set 3 • Rest: 60s",
                ],
              ),

              WorkoutExerciseCard(
                number: "6",
                title: "Glute Bridges",
                subTitle: "3 sets × 15 reps",
                imageUrl:
                    "https://images.unsplash.com/photo-1518611012118-696072aa579a?w=400&h=300&fit=crop",
                setTexts: [
                  "Set 1 • Rest: 60s",
                  "Set 2 • Rest: 60s",
                  "Set 3 • Rest: 60s",
                ],
              ),

              SizedBox(height: 10.h),
              WorkoutStartButton(
                onPressed: () {
                  print("Workout started!");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
