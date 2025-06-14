import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';
import 'package:pafcosta/common_widgets/custom_cached_network_image.dart';
import 'package:pafcosta/features/ranking/data/models/ranking_model.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:pafcosta/helpers/loading_helper.dart';
import 'package:pafcosta/helpers/navigation_service.dart';

import '../../../common_widgets/custom_alert_dialog.dart';
import '../../../common_widgets/custom_appbar.dart';
import '../../../common_widgets/custom_body_text_widget.dart';
import '../../../common_widgets/waiting_widget.dart';
import '../../../constants/app_constants.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/di.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_acess.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../widgets/profile_tile_widget.dart';

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({super.key});

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  @override
  void initState() {
    super.initState();
    rankingLevelRxObj.rankingLevelRx(userId: appData.read(kKeyUserId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        title: 'Meu Perfil',
        leading: BackButton(
          color: AppColors.c000000,
          onPressed: () {
            NavigationService.navigateToWithArgs(Routes.navigationBarScreen, {
              "index": 2,
            });
          },
        ),
      ),

      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: StreamBuilder<RankingLevelModel>(
          stream: rankingLevelRxObj.rankingLevelRxStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: WaitingWidget());
            } else if (snapshot.hasError) {
              return Center(child: Text('Something went wrong'));
            } else if (snapshot.hasData) {
              RankingLevelModel? rankingLevelModel = snapshot.data;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Body Text
                  CustomBodyTextWidget(
                    titleText: 'Meu perfil',
                    subTitleText: 'Consulte as suas informações.',
                  ),

                  Row(
                    spacing: 15.w,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ClipOval(
                        child: CustomCachedNetworkImage(
                          imageUrl:
                              rankingLevelModel?.data?.userRanking?.avatarUrl ??
                              '',
                          width: 100.w,
                          height: 100.h,
                        ),
                      ),

                      Column(
                        spacing: 3.h,
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            rankingLevelModel?.data?.userRanking?.name ?? '',
                            style: TextFontStyle.textStyle16c101820Nunitow700,
                          ),
                          Text(
                            rankingLevelModel
                                    ?.data
                                    ?.userRanking
                                    ?.currentUserLevel ??
                                '',
                            style: TextFontStyle.textStyle16c101820Nunitow400,
                          ),
                          UIHelper.verticalSpace(5.h),
                          CustomButton(
                            buttonName: 'Editar perfil',
                            onPressed: () {
                              NavigationService.navigateTo(
                                Routes.editProfileScreen,
                              );
                            },
                            borderRadius: 15.r,
                            side: BorderSide.none,
                            height: 0.h,
                            width: 0.w,
                            padding: EdgeInsets.symmetric(
                              horizontal: 25.w,
                              vertical: 15.h,
                            ),
                            color: AppColors.cF1C400,
                            textStyle:
                                TextFontStyle.textStyle16c101820NunitoW800,
                          ),
                        ],
                      ),
                    ],
                  ),

                  UIHelper.verticalSpace(20.h),

                  ProfileTileWidget(
                    title: 'Guardados',
                    subtitle: 'Consulte as publicações guardadas.',
                    onTap: () {
                      NavigationService.navigateTo(Routes.favoriteScreen);
                    },
                  ),
                  ProfileTileWidget(
                    title: 'Histórico de publicações',
                    subtitle: 'Consulte o estado das suas publicações.',
                    onTap: () {
                      NavigationService.navigateTo(Routes.historyScreen);
                    },
                  ),
                  ProfileTileWidget(
                    title: 'Terminar sessão',
                    subtitle: 'Terminar sessão neste dispositivo.',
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

                          logoutRxObj.logoutRx().waitingForFutureWithoutBg().then((success){
                            if(success){
                              NavigationService.navigateToUntilReplacement(Routes.logInScreen);
                            }
                          });
                        },
                        titleTextStyle: TextFontStyle
                            .textStyle24cF1C400NunitoW700
                            .copyWith(color: AppColors.cFFA500),
                      );
                    },
                  ),
                ],
              );
            } else {
              return SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
