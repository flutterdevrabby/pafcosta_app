import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';

class TaskOuterWidget extends StatelessWidget {
  final GestureTapCallback onTap;
  final String title;
  final bool isShow;
  final Widget child;

  const TaskOuterWidget({
    super.key,
    required this.onTap,
    required this.title,
    required this.isShow,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: TextFontStyle.textStyle16c101820NunitoW700),

                SvgPicture.asset(
                  isShow ? Assets.icons.arrowUp : Assets.icons.arrowDown,
                  width: 20.w,
                  height: 20.h,
                  fit: BoxFit.none,
                ),
              ],
            ),

            UIHelper.verticalSpace(10.h),

            Container(
              decoration: ShapeDecoration(
                color: AppColors.cF6F6F6,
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
              child: child,
            ),

            UIHelper.verticalSpace(15.h),
          ],
        ),
      ),
    );
  }
}
