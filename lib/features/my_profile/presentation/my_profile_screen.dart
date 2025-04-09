import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:pafcosta/helpers/navigation_service.dart';

import '../../../common_widgets/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../../task/widgets/notification_badges.dart';
import '../widgets/profile_tile_widget.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        automaticallyImplyLeading: false,
        height: 60.h,
        backgroundColor: AppColors.cF1C400,
        title: 'Meu Perfil',
        style: TextFontStyle.textStyle18c000000NunitoSansW700.copyWith(
          fontFamily: 'Nunito',
        ),
        leading: BackButton(
          color: AppColors.c000000,
          onPressed: () {
            NavigationService.navigateTo(Routes.navigationBarScreen);
          },
        ),
        actions: [
          NotificationBadge(notificationCount: 3, onTap: () {}),
          UIHelper.horizontalSpace(5.w),
          Builder(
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
        ],
      ),

      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(10.h),
            Text(
              'Meu perfil',
              style: TextFontStyle.textStyle24c101820NunitoW700,
            ),
            UIHelper.verticalSpace(5.h),
            Text(
              'Consulte as suas informações.',
              style: TextFontStyle.textStyle15c101820NunitoSansW400,
            ),
            UIHelper.verticalSpace(20.h),

            Row(
              spacing: 15.w,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset(
                  Assets.images.avatar.path,
                  width: 100.w,
                  height: 100.h,
                  fit: BoxFit.cover,
                ),

                Column(
                  spacing: 3.h,
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      'João Silva',
                      style: TextFontStyle.textStyle16c101820Nunitow700,
                    ),
                    Text(
                      'Patamar Bronze',
                      style: TextFontStyle.textStyle16c101820Nunitow400,
                    ),
                    UIHelper.verticalSpace(5.h),
                    CustomButton(
                      buttonName: 'Editar perfil',
                      onPressed: () {},
                      borderRadius: 15.r,
                      side: BorderSide.none,
                      height: 0.h,
                      width: 0.w,
                      padding: EdgeInsets.symmetric(
                        horizontal: 25.w,
                        vertical: 15.h,
                      ),
                      color: AppColors.cF1C400,
                      textStyle: TextFontStyle.textStyle16c101820NunitoW800,
                    ),
                  ],
                ),
              ],
            ),

            UIHelper.verticalSpace(20.h),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 3,
              itemBuilder: (_, index) {
                return ProfileTileWidget(
                  title: 'Guardados',
                  subtitle: 'Histórico de publicações',
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
