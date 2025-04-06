import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../constants/text_font_style.dart';
import '../gen/assets.gen.dart';
import '../gen/colors.gen.dart';
import '../helpers/ui_helpers.dart';
import 'custom_button.dart';

Future<void> showCustomDialog({
  required BuildContext context,
  String? icon,
  String? title,
  String? subTitle,
  String? button1Text,
  TextStyle? titleTextStyle,     
  TextStyle? subTitleTextStyle,  
  String? button2Text,
  VoidCallback? button1Action,
  VoidCallback? button2Action,
    TextAlign? titleAlign,
  TextAlign? subTitleAlign,
}) {
  return showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) => AlertDialog(
      contentPadding: EdgeInsets.zero,
      content: Container(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            UIHelper.verticalSpaceMediumLarge,
            SvgPicture.asset(
              icon ?? Assets.icons.about,
              fit: BoxFit.none,
              width: 40.w,
              height: 40.h,
            ),

            // Title Text
            UIHelper.verticalSpaceMediumLarge,
            Text(
              title ?? "Title Here", textAlign: titleAlign,
              style: titleTextStyle ?? TextFontStyle.textStyle24cF1C400NunitoW700,
            ),

            // Sub Title Text
            UIHelper.verticalSpaceMediumLarge,
            Text(
              subTitle ?? "Sub Title Here",
              style: subTitleTextStyle ?? TextFontStyle.textStyle15c101820NunitoW400,
             textAlign: subTitleAlign,
            ),

            UIHelper.verticalSpaceMedium,

            // Button 1
            CustomButton(
              buttonName: button1Text ?? "Button 1",
              onPressed: button1Action,
              color: AppColors.cF1C400,
              side: BorderSide.none,
              textStyle: TextFontStyle.textStyle15c000000NunitoSansSemiBoldw700,
              borderRadius: 14.r,
            ),

            UIHelper.verticalSpaceSmall,

            // Button 2
            CustomButton(
              buttonName: button2Text ?? "Button 2",
              onPressed: button2Action,
              color: AppColors.cF1C400,
              side: BorderSide.none,
              textStyle: TextFontStyle.textStyle15c000000NunitoSansSemiBoldw700,
              borderRadius: 14.r,
            ),

            UIHelper.verticalSpace(30.h),
          ],
        ),
      ),
    ),
  );
}
