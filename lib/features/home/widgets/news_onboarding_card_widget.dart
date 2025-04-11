import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/colors.gen.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

class NewsOnboardingCardWidget extends StatelessWidget {
  final String userProfileImage;
  final String name;
  final String desination;
  final String description;
  final String image;

  const NewsOnboardingCardWidget({
    super.key,

    required this.userProfileImage,
    required this.name,
    required this.desination,
    required this.description,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15.h),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
      //width: 1.sw,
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
            children: [
              // Image
              Container(
                width: 35.w,
                height: 35.w,
                decoration: ShapeDecoration(
                  image: DecorationImage(
                    image: AssetImage(userProfileImage),
                    fit: BoxFit.cover,
                  ),
                  shape: OvalBorder(),
                ),
              ),

              UIHelper.horizontalSpace(10.w),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextFontStyle.textStyle15c101820NunitoSansW700,
                  ),
                  Text(
                    desination,
                    style: TextFontStyle.textStyle13c101820NunitoSansW400,
                  ),
                ],
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),
          Row(
          
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10.w,
            children: [
              Expanded(
                child: Text(
                  textAlign: TextAlign.justify,
                  style: TextFontStyle.textStyle15c101820NunitoSansW400,
                  description,
                ),
              ),
              UIHelper.horizontalSpace(5.w),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15.r),
                  child: Image.asset(image, fit: BoxFit.contain),
                ), 
              ),
            ],
          ),
        ],
      ),
    );
  }
}
