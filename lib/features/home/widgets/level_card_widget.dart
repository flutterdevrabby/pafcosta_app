import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/gen/colors.gen.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import 'package:percent_indicator/percent_indicator.dart';

import '../../../constants/text_font_style.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';

class LevelCardWidget extends StatelessWidget {
  const LevelCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(15.sp),
          margin: EdgeInsets.symmetric(horizontal: 15.w),
          decoration: BoxDecoration(
            color: AppColors.cFFFFFF,
            borderRadius: BorderRadius.circular(15.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10.r,
                offset: Offset(0, 4.h),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.35,
                    child: Text(
                      'Evolução',
                      style: TextFontStyle.textStyle16c101820NunitoW700,
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.37,
                    child: InkWell(
                      onTap: (){
                         NavigationService.navigateToWithArgs(
                          Routes.navigationBarScreen,
                          {"index": 1},
                        );
                      },
                      child: Text(
                        'Ver mais',
                        style: TextFontStyle.textStyle13c101820NunitoSansW600
                            .copyWith(
                              decoration: TextDecoration.underline,
                              decorationThickness: 1.5.w,
                            ),
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ),
                ],
              ),

              UIHelper.verticalSpace(10.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            Assets.images.bronze.path,
                            height: 55.h,
                            width: 50.w,
                          ),
                          UIHelper.horizontalSpace(10.w),
                          Column(
                            children: [
                              Text(
                                'Patamar Bronze',
                                style:
                                    TextFontStyle.textStyle16c101820NunitoW700,
                              ),
                              UIHelper.verticalSpace(5.h),
                              Text(
                                '250 pontos para o\npróximo patamar',
                                style:
                                    TextFontStyle.textStyle15c101820NunitoW400,
                              ),
                            ],
                          ),
                        ],
                      ),

                      UIHelper.verticalSpace(20.h),
                      Text(
                        'Data da conquista',
                        style: TextFontStyle.textStyle13c101820NunitoSansW600,
                      ),
                      UIHelper.verticalSpace(5.h),
                      Text(
                        '05 de fevereiro 2025',
                        style: TextFontStyle.textStyle13c101820NunitoSansW600
                            .copyWith(fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),

                  CircularPercentIndicator(
                    radius: 50.r,
                    lineWidth: 10.w,
                    percent: 0.75,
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
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text('pontos', style: TextStyle(fontSize: 14.sp)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
