import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';
import 'package:pafcosta/constants/text_font_style.dart';

import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../task/widgets/notification_badges.dart';
import '../widgets/custom_drawer_widget.dart';
import '../widgets/level_card_widget.dart';
import '../widgets/point_card_widget.dart';
import '../widgets/task_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        title: 'Início',
        backgroundColor: AppColors.cF1C400,
        style: TextFontStyle.textStyle18c000000Nunitow700,
        leading: Padding(
          padding: EdgeInsets.only(left: 10.w),
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Assets.images.avatar.path),
              ),
            ),
          ),
        ),
        actions: [
          NotificationBadge(
            notificationCount: 3,
            onTap: () {
              log('Tapped me');
            },
          ),
          UIHelper.horizontalSpace(5.w),
          Padding(
            padding: EdgeInsets.only(right: 10.w),
            child: Builder(
              builder:
                  (context) => IconButton(
                    icon: SvgPicture.asset(
                      Assets.icons.menuBar,
                      width: 25.w,
                      height: 25.h,
                      fit: BoxFit.none,
                      colorFilter: ColorFilter.mode(
                        AppColors.c000000,
                        BlendMode.srcIn,
                      ),
                    ),
                    onPressed: () {
                      Scaffold.of(context).openEndDrawer();
                    },
                  ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 1.sw,
                  color: AppColors.cF1C400,
                  height: 0.40.sh,
                ),

                UIHelper.verticalSpace(10.h),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    spacing: 5.h,
                    children: [
                      Text(
                        'Olá, João',
                        style: TextFontStyle.textStyle32c101820Nunitow700
                            .copyWith(color: AppColors.c000000),
                      ),
                      Text(
                        ' Venha acumular mais pontos',
                        style: TextFontStyle.textStyle18c000000NunitoSansW700
                            .copyWith(
                              color: AppColors.c000000,
                              fontWeight: FontWeight.w400,
                            ),
                      ),
                    ],
                  ),
                ),

                Positioned(child: PointCardWidget()),

                   Positioned(child: LevelCardWidget()),
              ],
            ),


            TaskCardWidget(),
          ],
        ),
      ),
    );
  }
}
