import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/gen/colors.gen.dart';

class NotificationBadge extends StatelessWidget {
  final int notificationCount;
  final VoidCallback? onTap;

  const NotificationBadge({
    super.key,
    required this.notificationCount,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return badges.Badge(badgeAnimation: badges.BadgeAnimation.rotation(),
      position: badges.BadgePosition.topEnd(end: -3.w, top: 4.h),
      showBadge: notificationCount > 0,
      badgeStyle: badges.BadgeStyle(shape: badges.BadgeShape.circle,
        badgeColor: AppColors.c000000, 
        padding: EdgeInsets.all(5.w), 
      ),
      badgeContent: Text(
        notificationCount.toString(),
        style: TextFontStyle.textStyle10cFFFFFFNunitow700,
      ),
      child: IconButton(
        icon: SvgPicture.asset(
          Assets.icons.notification,
          width: 25.w,
          height: 25.h,
          fit: BoxFit.none,
          colorFilter: ColorFilter.mode(
            AppColors.c000000,
            BlendMode.srcIn,
          ),
        ),
        onPressed: onTap, 
      ),
    );
  }
}
