import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/features/home/widgets/drawer_list_tile_widget.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:pafcosta/helpers/loading_helper.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

import '../../../common_widgets/custom_alert_dialog.dart';
import '../../../gen/colors.gen.dart';
import '../../../networks/api_acess.dart';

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
            /* UIHelper.verticalSpaceMedium,
             DrawerListTileWidget(
              title: 'Definições',
              icon: Assets.icons.arrowRight,
              onTap: () {
                //  CustomAwesomeSnackBar();
              },
            ), */
            UIHelper.verticalSpaceMedium,
            DrawerListTileWidget(
              title: 'Terminar Sessão',
              icon: Assets.icons.arrowRight,
              onTap: () {
                showCustomDialog(
                  subTitleAlign: TextAlign.justify,
                  // ignore: use_build_context_synchronously
                  context: context,
                  icon: Assets.icons.aboutOrange,
                  title: 'Terminar sessão?',
                  subTitle:
                      'Tem a certeza que quer terminar a sua sessão? Terá de iniciar sessão novamente para aceder à plataforma.',
                  button1Text: 'Cancelar',
                  button2Text: 'Terminar sessão',
                  button1Action: () {
                    NavigationService.goBack;
                  },
                  button2Action: () {
                    logoutRxObj.logoutRx().waitingForFutureWithoutBg().then((
                      success,
                    ) {
                      if (success) {
                        NavigationService.navigateToUntilReplacement(
                          Routes.logInScreen,
                        );
                      }
                    });
                  },
                  titleTextStyle: TextFontStyle.textStyle24cF1C400NunitoW700
                      .copyWith(color: AppColors.cFFA500),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
