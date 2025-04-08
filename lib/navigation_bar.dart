import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/assets.gen.dart';

import 'features/Evolution/presentaion/evolution_screen.dart';
import 'features/home/presentation/home_screen.dart';
import 'features/ranking/presentation/ranking_screen.dart';
import 'features/social/presentation/social_screen.dart';
import 'features/task/presentation/task_screen.dart';
import 'gen/colors.gen.dart';
import 'helpers/ui_helpers.dart';

class NavigationBarScreen extends StatefulWidget {
  const NavigationBarScreen({super.key});

  @override
  State<NavigationBarScreen> createState() => _NavigationBarScreenState();
}

class _NavigationBarScreenState extends State<NavigationBarScreen> {
  // List of screens
  final List<Widget> _screen = [
    TaskScreen(),
    EvolutionScreen(),
    const HomeScreen(),
    const RankingScreen(),
    const SocialScreen(),
  ];

  int _selectedIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screen[_selectedIndex],
      bottomNavigationBar: Container(
        margin: EdgeInsets.symmetric(vertical: 20.h, horizontal: 30.w),
        padding: EdgeInsets.symmetric(vertical: 20.h),
        decoration: ShapeDecoration(
          color: AppColors.cFFFFFF,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
          ),
          shadows: [
            BoxShadow(
              color: Color(0x0C000000),
              blurRadius: 13.r,
              offset: Offset(-3.w, 7.h),
            ),
          ],
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Assets.icons.tarefasBottomIcon, "Tarefas", 0),
            _buildNavItem(Assets.icons.evolucaoBottomIcon, "Evolução", 1),
            _buildNavItem(Assets.icons.homeBottomIcon, "Início", 2),
            _buildNavItem(Assets.icons.rankingBottomIcon, "Ranking", 3),
            _buildNavItem(Assets.icons.socialBottomIcon, "Social", 4),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(String icon, String label, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            icon,
            fit: BoxFit.none,
            width: 20.w,
            height: 20.h,
            colorFilter: ColorFilter.mode(
              _selectedIndex == index ? AppColors.cF1C400 : AppColors.c101820,
              BlendMode.srcIn,
            ),
          ),

          UIHelper.verticalSpace(5.h),

          Text(
            label,
            style:
                _selectedIndex == index
                    ? TextFontStyle.textStyle10c101820NunitoSansW600.copyWith(
                      color: AppColors.cF1C400,
                    )
                    : TextFontStyle.textStyle10c101820NunitoSansW600,
          ),

          UIHelper.verticalSpace(5.h),
          SvgPicture.asset(
            colorFilter: ColorFilter.mode(
              _selectedIndex == index ? AppColors.cF1C400 : Colors.transparent,
              BlendMode.srcIn,
            ),
            Assets.icons.dotIcon,
            fit: BoxFit.none,
            width: 4.w,
            height: 4.h,
          ),
        ],
      ),
    );
  }
}
