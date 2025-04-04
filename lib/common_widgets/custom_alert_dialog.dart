import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/gen/colors.gen.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

Future<void> showCustomDialog({
  required BuildContext context,
  String? icon,
  String? title,
  String? subTitle,
  String? button1Text,
  TextFontStyle? subTitleTextStyle,
  String? button2Text,
  VoidCallback? button1Action,
  VoidCallback? button2Action,
}) {
  return showDialog(
    context: context,
    barrierDismissible: true,
    builder:
        (context) => AlertDialog(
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
                  title ?? "Title Here",
                  style: TextFontStyle.textStyle24cF1C400NunitoW700,
                ),

                //Sub Title Text
                UIHelper.verticalSpaceMediumLarge,
                Text(
                  subTitle ?? "Sub Title Here",
                  style: (subTitleTextStyle ?? TextFontStyle.textStyle15c101820NunitoW400) as TextStyle?,
                ),

                UIHelper.verticalSpaceMedium,
                //button 1
                CustomButton(
                  buttonName: button1Text ?? "Button 1",
                  onPressed: button1Action,
                  color: AppColors.cF1C400,
                  side: BorderSide.none,
                  textStyle:
                      TextFontStyle.textStyle15c000000NunitoSansSemiBoldw700,
                  borderRadius: 14.r,
                ),

                UIHelper.verticalSpaceSmall,
                //button 2
                CustomButton(
                  buttonName: button2Text ?? "Button 2",
                  onPressed: button2Action,
                  color: AppColors.cF1C400,
                  side: BorderSide.none,
                  textStyle:
                      TextFontStyle.textStyle15c000000NunitoSansSemiBoldw700,
                  borderRadius: 14.r,
                ),
                UIHelper.verticalSpace(30.h),
              ],
            ),
          ),
        ),
  );
}
