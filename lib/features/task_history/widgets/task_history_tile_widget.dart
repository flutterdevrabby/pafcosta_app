import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/colors.gen.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

class TaskHistoryTileWidget extends StatelessWidget {
  final String taskStatus;
  final String time;
  final String points;
  final String title;
  final String subtitle;
  final Color backgroundColor;
  const TaskHistoryTileWidget({
    super.key,

    required this.taskStatus,
    required this.time,
    required this.points,
    required this.title,
    required this.subtitle,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.r),
        ),
        shadows: [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 13.r,
            offset: Offset(-3.w, 7.h),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Task Approve or Pending Widget
          Container(
            width: 1.sw,
            padding: EdgeInsets.symmetric(vertical: 5.h),
            decoration: ShapeDecoration(
              color: backgroundColor, // AppColors.c28A745,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15.r),
                  topRight: Radius.circular(15.r),
                ),
              ),
            ),

            child: Text(
              taskStatus,
              textAlign: TextAlign.center,
              style: TextFontStyle.textStyle10cFFFFFFNunitoSansw700,
            ),
          ),

          UIHelper.verticalSpace(18.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  time,
                  style: TextFontStyle.textStyle13c101820NunitoSansW600,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
                  decoration: ShapeDecoration(
                    color: AppColors.cF6F6F6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                  ),
                  child: Text(
                    points,
                    style: TextFontStyle.textStyle13c101820NunitoSansW600,
                  ),
                ),
              ],
            ),
          ),

          UIHelper.verticalSpace(8.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Text(
              title,
              style: TextFontStyle.textStyle15c101820NunitoW700,
            ),
          ),
          UIHelper.verticalSpace(2.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Text(
              subtitle,
              style: TextFontStyle.textStyle13c101820NunitoSansW600,
            ),
          ),
          UIHelper.verticalSpace(15.h),
        ],
      ),
    );
  }
}
