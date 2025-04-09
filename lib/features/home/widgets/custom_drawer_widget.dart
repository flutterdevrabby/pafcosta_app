import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pafcosta/common_widgets/custom_snakbar.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/features/home/widgets/drawer_list_tile_widget.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

class CustomDrawerWidget extends StatelessWidget {
  const CustomDrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15.r),
          bottomLeft: Radius.circular(15.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpaceLarge,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Menu', style: TextFontStyle.textStyle24c101820Nunitow700),
                IconButton(
                  onPressed: () {
                    NavigationService.goBack;
                  },
                  icon: SvgPicture.asset(
                    Assets.icons.close,
                    width: 30.w,
                    height: 30.h,
                    fit: BoxFit.none,
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(30.h),
            DrawerListTileWidget(
              title: 'Meu Perfil',
              icon: Assets.icons.arrowRight,
              onTap: () {
                NavigationService.navigateTo(Routes.myProfileScreen);
              },
            ),
            UIHelper.verticalSpaceMedium,
            DrawerListTileWidget(
              title: 'Votação Anual',
              icon: Assets.icons.arrowRight,
              onTap: () {
                NavigationService.navigateTo(Routes.anualVotingScreen);
              },
            ),
            UIHelper.verticalSpaceMedium,
            DrawerListTileWidget(
              title: 'Definições',
              icon: Assets.icons.arrowRight,
              onTap: () {
                CustomAwesomeSnackBar();
              },
            ),
            UIHelper.verticalSpaceMedium,
            DrawerListTileWidget(
              title: 'Terminar Sessão',
              icon: Assets.icons.arrowRight,
              onTap: () {
                CustomAwesomeSnackBar();
              },
            ),
          ],
        ),
      ),
    );
  }
}
