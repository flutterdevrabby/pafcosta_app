import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'gen/assets.gen.dart';
import 'gen/colors.gen.dart';

final class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
 /*  @override
  void initState() {
    jobPositionRxObj.jobPositionRx();
    super.initState();
  } */

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cF1C400,
      body: Center(
        child: SvgPicture.asset(
          width: 250.w,
          height: 170.h,
          Assets.icons.logo,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
