import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';

class DrawerListTileWidget extends StatelessWidget {
  final String title;
  final String icon;
  final VoidCallback onTap;
  const DrawerListTileWidget({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
        decoration: ShapeDecoration(
          color: AppColors.cF1C400,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.r),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: TextFontStyle.textStyle15c101820NunitoW700),
            SvgPicture.asset(
              icon,
              width: 20.w,
              height: 20.h,
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }
}
