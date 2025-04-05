import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/constants/text_font_style.dart';

import '../gen/colors.gen.dart';


class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool automaticallyImplyLeading;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final TextStyle? style;
  final bool centerTitle;
  final double height;
  final Widget? leading;

  const CustomAppBar({
    super.key,
     this.title,
    this.centerTitle = true,
    this.automaticallyImplyLeading = true,
    this.actions,
    this.backgroundColor,
    this.foregroundColor,
    this.style,
    this.leading,
    this.height = 56,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: leading,
      title: Text(title ?? '', style: style  ?? TextFontStyle.textStyle16c000000Inter600),
      centerTitle: centerTitle,
      automaticallyImplyLeading: automaticallyImplyLeading,
      foregroundColor: foregroundColor ?? AppColors.c000000,
      actions: actions,
      backgroundColor: backgroundColor ?? AppColors.cFFFFFF,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height.h);
}
