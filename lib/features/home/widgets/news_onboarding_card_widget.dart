import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/gen/colors.gen.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

class NewsOnboardingCardWidget extends StatelessWidget {
  const NewsOnboardingCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
      width: 1.sw,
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
              Container(
                width: 35.w,
                height: 35.w,
                decoration: ShapeDecoration(
                  image: DecorationImage(
                    image: AssetImage(Assets.images.userProfile.path),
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
                    'Manuel Martins',
                    style: TextFontStyle.textStyle15c101820NunitoSansW700,
                  ),
                  Text(
                    'Responsável de segurança',
                    style: TextFontStyle.textStyle13c101820NunitoSansW400,
                  ),
                ],
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),
          Row(
            spacing: 10.w,
            children: [
              Expanded(
                child: Text(
                  textAlign: TextAlign.justify,
                  style: TextFontStyle.textStyle15c101820NunitoSansW400,
                  'A segurança começa com pequenos gestos! Vamos juntos criar um local de trabalho mais protegido. Venham participar no treino básico de segurança',
                ),
              ),
              UIHelper.horizontalSpace(5.w),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15.r),
                  child: Image.asset(
                    Assets.images.userImage.path,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
