import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/assets.gen.dart';

import 'features/Evolution/presentaion/evolution_screen.dart';
import 'features/home/presentation/home_screen.dart';
import 'features/ranking/presentation/ranking_screen.dart';
import 'features/social/presentation/social_screen.dart';
import 'features/task/presentation/task_screen.dart';
import 'gen/colors.gen.dart';

class NavigationBarScreen extends StatefulWidget {
  const NavigationBarScreen({super.key});

  @override
  State<NavigationBarScreen> createState() => _NavigationBarScreenState();
}

class _NavigationBarScreenState extends State<NavigationBarScreen> {
  // List of screens
  final List<Widget> _screen = const [
    TaskScreen(),
    EvolutionScreen(),
    HomeScreen(),
    RankingScreen(),
    SocialScreen(),
  ];

  int _selectedIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          _screen[_selectedIndex],
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: 20.h),
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                padding: EdgeInsets.symmetric(vertical: 20.h),
                decoration: ShapeDecoration(
                  color: AppColors.cFFFFFF,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavItem(Assets.icons.tarefasBottomIcon, "Tarefas", 0),
                    _buildNavItem( Assets.icons.evolucaoBottomIcon, "Evolução", 1),
                    _buildNavItem(Assets.icons.homeBottomIcon, "Início", 2),
                    _buildNavItem(Assets.icons.rankingBottomIcon, "Ranking", 3),
                    _buildNavItem(Assets.icons.socialBottomIcon, "Social", 4),
                  ],
                ),
              ),
            ),
          ),
        ],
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
        spacing: 5.h,
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            icon,
            fit: BoxFit.contain,
            colorFilter: ColorFilter.mode(
              _selectedIndex == index ? AppColors.cF1C400 : AppColors.c101820,
              BlendMode.srcIn,
            ),
          ),
          Text(
            label,
            style:
                _selectedIndex == index
                    ? TextFontStyle.textStyle10c101820NunitoSansW600
                    : TextFontStyle.textStyle10c101820NunitoSansW600,
          ),
          SvgPicture.asset(
            Assets.icons.dotIcon,
            fit: BoxFit.none,
            width: 5.w,
            height: 5.h,
            colorFilter: ColorFilter.mode(
              _selectedIndex == index ? AppColors.cF1C400 : Colors.transparent,
              BlendMode.srcIn,
            ),
          ),
        ],
      ),
    );
  }
}
