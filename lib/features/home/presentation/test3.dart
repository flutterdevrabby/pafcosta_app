import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import 'package:percent_indicator/percent_indicator.dart';

import '../../../constants/text_font_style.dart';

class MyWidget3 extends StatefulWidget {
  const MyWidget3({super.key});

  @override
  State<MyWidget3> createState() => _MyWidget3State();
}

class _MyWidget3State extends State<MyWidget3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        padding: EdgeInsets.all(15.sp),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10.r,
              offset: Offset(0, 4.h),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top Row: Title & "Ver mais"
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Evolução',
                  style: TextFontStyle.textStyle16c101820NunitoW700,
                ),
                Text(
                  'Ver mais',
                  style: TextFontStyle.textStyle13c101820NunitoSansW600,
                ),
              ],
            ),

            UIHelper.verticalSpace(15.h),

            // Content Row: Badge, Title, Progress & Points
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Badge Column
                Column(
                  children: [
                    Image.asset(
                      Assets.images.bronze.path, // Adjust your image path
                      height: 55.h,
                      width: 50.w,
                    ),
                    UIHelper.verticalSpace(20.h),
                    Text(
                      'Patamar Bronze',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 10.w),

                // Title & Progress Info Column
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Patamar Bronze',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '250 pontos para o\npróximo patamar',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),

                // Circular Progress
                Padding(
                  padding: EdgeInsets.only(top: 5.h),
                  child: CircularPercentIndicator(
                    radius: 60.r,
                    lineWidth: 12.w,
                    percent: 0.45, // 45/100
                    animation: true,
                    circularStrokeCap: CircularStrokeCap.round,
                    backgroundColor: Colors.grey.shade200,
                    linearGradient: const LinearGradient(
                      colors: [Colors.yellow, Colors.amber],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    center: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '45',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'pontos',
                          style: TextStyle(fontSize: 12.sp),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Date Info (e.g., data da conquista)
            UIHelper.verticalSpace(10.h),
            Text(
              'Data da conquista: 05 de fevereiro 2025',
              style: TextStyle(
                fontSize: 12.sp,
                color: Colors.black45,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
