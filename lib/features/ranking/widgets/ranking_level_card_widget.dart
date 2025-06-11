import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_cached_network_image.dart';

import '../../../common_widgets/custom_button.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';

class RankingLevelCardWidget extends StatelessWidget {
  final String imageAvater;
  final String name;
  final String level;
  final String points;
  final String rankPosition;
  const RankingLevelCardWidget({
    super.key,
    required this.imageAvater,
    required this.name,
    required this.level,
    required this.points,
    required this.rankPosition,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        //    mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(50.r),
            child: CustomCachedNetworkImage(
             imageUrl:  imageAvater,
            
              width: 80.w,
              height: 80.h,
                     
            ),
          ),
          UIHelper.horizontalSpace(10.w),
          Column(
            spacing: 5.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: TextFontStyle.textStyle15c101820NunitoW700),
              Text(
                level,
                style: TextFontStyle.textStyle15c101820NunitoSansW700,
              ),
              Text(
                points,
                style: TextFontStyle.textStyle15c101820NunitoSansW700,
              ),
            ],
          ),
          Spacer(),
          CustomButton(
            borderRadius: 15.r,
            width: 90.w,
            height: 80.h,
            textStyle: TextFontStyle.textStyle15c101820NunitoW700,
            color: AppColors.cFFFFFF,
            side: BorderSide(color: AppColors.cF1C400, width: 1.w),
            buttonName: rankPosition,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
