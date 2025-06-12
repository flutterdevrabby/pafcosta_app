import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_cached_network_image.dart';
import 'package:pafcosta/gen/colors.gen.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import 'package:percent_indicator/percent_indicator.dart';

import '../../../constants/text_font_style.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';

class LevelCardWidget extends StatelessWidget {
  final String currentLevel;
  final String levelBadge;
  final String pointsNextLevel;
  final String lastAchievementDate;
  final String totalPoints;
  final double progressPercentage;
  const LevelCardWidget({
    super.key,
    required this.currentLevel,
    required this.levelBadge,
    required this.pointsNextLevel,
    required this.lastAchievementDate,
    required this.progressPercentage,
    required this.totalPoints,
  });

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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      onTap: () {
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
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Flexible(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CustomCachedNetworkImage(
                              imageUrl: levelBadge,
                              height: 55.h,
                              width: 50.w,
                              fit: BoxFit.contain,
                            ),
                            UIHelper.horizontalSpace(10.w),
                            Flexible(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    maxLines: 1,
                                    currentLevel,
                                    overflow: TextOverflow.ellipsis,
                                    style:
                                        TextFontStyle
                                            .textStyle16c101820NunitoW700,
                                  ),
                                  UIHelper.verticalSpace(5.h),
                                  Text(
                                    maxLines: 2,
                                    pointsNextLevel,
                                    overflow: TextOverflow.ellipsis,
                                    style:
                                        TextFontStyle
                                            .textStyle15c101820NunitoW400,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        UIHelper.verticalSpace(20.h),
                        Text(
                          maxLines: 1,

                          overflow: TextOverflow.ellipsis,
                          'Data da conquista',
                          style: TextFontStyle.textStyle13c101820NunitoSansW600,
                        ),
                        UIHelper.verticalSpace(5.h),
                        Text(
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          lastAchievementDate,
                          style: TextFontStyle.textStyle13c101820NunitoSansW600
                              .copyWith(fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ),

                  CircularPercentIndicator(
                    radius: 50.r,
                    lineWidth: 10.w,
                    percent: progressPercentage / 100,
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
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          totalPoints,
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
