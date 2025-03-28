import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/text_font_style.dart';
import '../gen/colors.gen.dart';


class CustomButton extends StatelessWidget {
  final String buttonName;
  final VoidCallback? onPressed;
  final double? height;
  final BorderSide? side;
  final double? width;
  final double? borderRadius;
  final Color? color;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;
  const CustomButton({
    required this.buttonName,
    this.onPressed,
    this.height,
    this.width,
    this.borderRadius,
    this.color,
    this.textStyle,
    this.padding,
    this.side,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 50.h,
      width: width ?? double.maxFinite,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? AppColors.c060644,
          shape: RoundedRectangleBorder(
            side: side ?? BorderSide.none,
            borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
          ),
        ),
        child: Text(
          buttonName,
          style: textStyle ?? TextFontStyle.textStyle15cFFFFFFPoppins400,
        ),
      ),
    );

    // MaterialButton(
    //   padding: padding,
    //   onPressed: onPressed,
    //   color: color,
    //   height: height,
    //   width: width,
    //   shape: RoundedRectangleBorder(
    //     side: side ?? BorderSide.none,
    //     borderRadius: BorderRadius.circular(10 ?? borderRadius!),
    //   ),
    //   child: Text(buttonName, style: textStyle),
    // );
  }
}
