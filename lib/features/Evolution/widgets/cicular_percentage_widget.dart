import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:percent_indicator/percent_indicator.dart';

import '../../../gen/colors.gen.dart';

class CicularPercentageWidget extends StatelessWidget {
  final String points;
  final double percent;
  const CicularPercentageWidget({super.key, required this.points, required this.percent});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularPercentIndicator(
        radius: 120.r,
        lineWidth: 16.w,
        percent: percent / 100,
        animation: true,
        circularStrokeCap: CircularStrokeCap.round,
        backgroundColor: AppColors.cFFFFFF,
        linearGradient: const LinearGradient(
          colors: [Color(0x66F1C400), Color(0xFFF1C400)],
          begin: Alignment.topCenter,
          end: Alignment.bottomLeft,
        ),
        center: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              points,
              style: TextFontStyle.textStyle16c101820Nunitow700.copyWith(
                fontSize: 38.sp,
                fontFamily: 'NunitoSans',
              ),
            ),
            Text(
              'pontos',
              style: TextFontStyle.textStyle16c101820NunitoSansw800.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}




