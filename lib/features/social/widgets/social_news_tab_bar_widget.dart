import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';

class SocialNewsTabBarWidget extends StatelessWidget {
  const SocialNewsTabBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        decoration: ShapeDecoration(
          color: AppColors.cFFFFFF,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.r),
          ),
        ),
        child: TabBar(
          physics: NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          labelPadding: EdgeInsets.zero,
          // ✅ Color for selected tab
          labelColor: AppColors.c101820,

          // ✅ Color for unselected tab
          unselectedLabelColor: AppColors.c101820,

          // ✅ Style for selected tab
          labelStyle: TextFontStyle.textStyle16c101820NunitoW700,

          // ✅ Style for unselected tab
          unselectedLabelStyle: TextFontStyle.textStyle16c101820NunitoW400,

          // ✅ Selected Tab Indicator Background Color when any Tab is selected
          indicator: ShapeDecoration(
            color: AppColors.cF1C400,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.r),
            ),
          ),
          tabs: const [
            Tab(text: 'Tudo'),
            Tab(text: 'Empresa'),
            Tab(text: 'Tendências'),
          ],
        ),
      ),
    );
  }
}
