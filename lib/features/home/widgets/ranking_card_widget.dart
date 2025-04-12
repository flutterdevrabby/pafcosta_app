import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/gen/colors.gen.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

import '../../../constants/text_font_style.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';

class RankingCardWidget extends StatelessWidget {
  const RankingCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
      width: 0.50.sw,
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
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                'Ranking',
                style: TextFontStyle.textStyle16c101820NunitoW700,
              ),
              InkWell(
                onTap: (){
                   NavigationService.navigateToWithArgs(
                          Routes.navigationBarScreen,
                          {"index": 3},
                        );
                },
                child: Text(
                  'Ver mais',
                  style: TextFontStyle.textStyle13c101820NunitoSansW600.copyWith(
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(20.h),

          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                Assets.images.avatar.path,
                height: 80.h,
                width: 80.w,
                fit: BoxFit.cover,
              ),
              UIHelper.verticalSpace(10.h),
              Text(
                'João Silva',
                style: TextFontStyle.textStyle15c101820NunitoSansW600,
              ),
              UIHelper.verticalSpace(5.h),
              Text(
                '45 pontos',
                style: TextFontStyle.textStyle15c101820NunitoSansW600,
              ),
              UIHelper.verticalSpace(30.h),

              CustomButton(
                buttonName: '50º lugar',
                onPressed: () {},
                borderRadius: 15.r,
                color: AppColors.cFFFFFF,
                side: BorderSide(color: AppColors.cF1C400, width: 1.w),
                textStyle: TextFontStyle.textStyle15c101820NunitoW700,
              ),
            ],
          ),
          UIHelper.verticalSpace(10.h),
        ],
      ),
    );
  }
}
