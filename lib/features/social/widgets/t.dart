import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import '../../../gen/colors.gen.dart';

class PendingTaskWidget extends StatelessWidget {
  final String isStatus;
  final String title;
  final String points;
  final String subtitle;
  final String date;

  const PendingTaskWidget({
    super.key,

    required this.isStatus,
    required this.title,
    required this.points,
    required this.subtitle,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      decoration: ShapeDecoration(
        color: AppColors.cFFFFFF,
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Tarefas Pendentes',
                style: TextFontStyle.textStyle16c101820NunitoW700,
              ),

              SvgPicture.asset(
                Assets.icons.arrowUp,
                width: 20.w,
                height: 20.h,
                fit: BoxFit.none,
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          Container(
            decoration: ShapeDecoration(
              color: AppColors.cF6F6F6,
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
                //Text Widget
                Container(
                  width: 1.sw,
                  padding: EdgeInsets.symmetric(vertical: 5.h),
                  decoration: ShapeDecoration(
                    color: AppColors.cFFA500,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(15.r),
                        topRight: Radius.circular(15.r),
                      ),
                    ),
                  ),
                  child: Text(
                    isStatus,
                    style: TextFontStyle.textStyle10cFFFFFFNunitoSansw600,

                    textAlign: TextAlign.center,
                  ),
                ),

                UIHelper.verticalSpace(15.h),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SvgPicture.asset(
                        Assets.icons.checkbox,
                        width: 18.w,
                        height: 18.h,
                        fit: BoxFit.none,
                      ),
                      UIHelper.horizontalSpace(10.w),
                      Expanded(
                        child: Text(
                          title,
                          style: TextFontStyle.textStyle15c101820NunitoW700,
                        ),
                      ),
                      Spacer(),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 5.w,
                            vertical: 12.h,
                          ),

                          decoration: ShapeDecoration(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15.r),
                            ),
                          ),
                          child: Text(
                            points,
                            textAlign: TextAlign.center,
                            style:
                                TextFontStyle.textStyle13c101820NunitoSansW400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Text(
                    subtitle,
                    style: TextFontStyle.textStyle15c101820NunitoSansW400,
                  ),
                ),
                UIHelper.verticalSpace(10.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Text(
                    date,
                    style: TextFontStyle.textStyle10c101820NunitoSansW400,
                  ),
                ),
                UIHelper.verticalSpace(10.h),
              ],
            ),
          ),
          UIHelper.verticalSpace(15.h),
        ],
      ),
    );
  }
}
