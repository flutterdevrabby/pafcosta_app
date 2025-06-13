import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/assets.gen.dart';

class ProfileTileWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  const ProfileTileWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:onTap ,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10.h),
        width: 1.sw,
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
        child: ListTile(
          title: Text(title, style: TextFontStyle.textStyle16c101820NunitoW700),
          subtitle: Text(
            subtitle,
            style: TextFontStyle.textStyle16c101820NunitoW400,
          ),
          trailing: SvgPicture.asset(
            Assets.icons.arrowRight,
            width: 30.w,
            height: 30.h,
            fit: BoxFit.none,
          ),
        ),
      ),
    );
  }
}
