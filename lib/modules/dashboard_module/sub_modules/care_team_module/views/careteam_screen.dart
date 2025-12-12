import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/care_team_module/widgets/generate_health_report_button.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/care_team_module/widgets/provider_card.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/care_team_module/widgets/care_team_card.dart';

class CareTeamScreen extends StatefulWidget {
  const CareTeamScreen({super.key});

  @override
  State<CareTeamScreen> createState() => _CareTeamScreenState();
}

class _CareTeamScreenState extends State<CareTeamScreen> {
  // Switch states
  bool weightMetrics = false;
  bool medicationAdherence = false;
  bool symptomReports = false;
  bool nutritionLogs = false;
  bool exerciseData = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Care Team',
            style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings, size: 26.sp),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // My Providers Section
              Text(
                "MY PROVIDERS",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade700,
                ),
              ),
              SizedBox(height: 12.h),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12.w,
                mainAxisSpacing: 12.h,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  providerCard(
                    imageUrl:
                        'https://img.freepik.com/premium-photo/doctor-with-dress_984354-5419.jpg',
                    name: 'Dr. Jennifer Smith',
                    title: 'Endocrinologist',
                  ),
                  providerCard(
                    imageUrl:
                        'https://static.vecteezy.com/system/resources/previews/035/026/189/large_2x/ai-generated-portrait-of-a-female-doctor-standing-in-front-of-a-white-background-generative-ai-free-photo.jpg',
                    name: 'Sarah Johnson, RD',
                    title: 'Registered Dietitian',
                  ),
                ],
              ),
              SizedBox(height: 24.h),

              // Upcoming Appointments Section
              Text(
                "UPCOMING APPOINTMENTA",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade700,
                ),
              ),
              SizedBox(height: 12.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          color: const Color.fromARGB(255, 84, 175, 250),
                          size: 16.sp,
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          'Dec 19, 2025 · 10:00 AM',
                          style: TextStyle(fontSize: 14.sp),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Dr. Smith - Follow-up Visit',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.videocam,
                        color: Colors.white,
                        size: 22.sp,
                      ),
                      label: Text(
                        'Join Telehealth',
                        style: TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          84,
                          175,
                          250,
                        ),
                        minimumSize: Size(double.infinity, 45.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24.h),

              // shared health data Section
              Text(
                "SHARED HEALTH DATA",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade700,
                ),
              ),
              SizedBox(height: 8.h),
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    CareTeamCard(
                      gradientColors: [
                        Colors.green.shade400,
                        Colors.green.shade600,
                      ],
                      icon: Icons.show_chart,
                      label: 'Weight & Body Metrics',
                      value: weightMetrics,
                      onChanged: (val) => setState(() => weightMetrics = val),
                    ),
                    CareTeamCard(
                      gradientColors: [
                        Colors.blue.shade400,
                        Colors.cyan.shade600,
                      ],
                      icon: Icons.medication,
                      label: 'Medication Adherence',
                      value: medicationAdherence,
                      onChanged: (val) =>
                          setState(() => medicationAdherence = val),
                    ),
                    CareTeamCard(
                      gradientColors: [
                        Colors.orange.shade400,
                        Colors.red.shade500,
                      ],
                      icon: Icons.assignment,
                      label: 'Symptom Reports',
                      value: symptomReports,
                      onChanged: (val) => setState(() => symptomReports = val),
                    ),
                    CareTeamCard(
                      gradientColors: [
                        Colors.yellow.shade400,
                        Colors.amber.shade600,
                      ],
                      icon: Icons.apple,
                      label: 'Nutrition Logs',
                      value: nutritionLogs,
                      onChanged: (val) => setState(() => nutritionLogs = val),
                    ),
                    CareTeamCard(
                      gradientColors: [
                        Colors.pink.shade400,
                        Colors.red.shade600,
                      ],
                      icon: Icons.favorite,
                      label: 'Exercise Data',
                      value: exerciseData,
                      onChanged: (val) => setState(() => exerciseData = val),
                    ),

                    SizedBox(height: 8.h),

                    GenerateHealthReportButton(
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
