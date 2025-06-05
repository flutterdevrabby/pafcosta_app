import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';

class RewardRequirementsWidget extends StatelessWidget {
  final String title;
  final String description;

  const RewardRequirementsWidget({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10.h),
      width: 1.sw,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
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
        spacing: 5.w,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SvgPicture.asset(
            height: 40.h,
            width: 40.w,
            fit: BoxFit.none,
            Assets.icons.checkCircleYellowBg,
          ),

          Expanded(
            child: Column(
              spacing: 3.h,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  title,
                  style: TextFontStyle.textStyle15c101820NunitoW700,
                ),
                Text(
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  description,
                  style: TextFontStyle.textStyle15c101820NunitoW400,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
