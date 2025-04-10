import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';

import '../../../common_widgets/custom_alert_dialog.dart';
import '../../../common_widgets/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../../task/widgets/notification_badges.dart';
import '../widgets/social_news_tab_bar_widget.dart';
import '../widgets/social_news_view_widget.dart';

class SocialScreen extends StatefulWidget {
  const SocialScreen({super.key});

  @override
  State<SocialScreen> createState() => _SocialScreenState();
}

class _SocialScreenState extends State<SocialScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        automaticallyImplyLeading: false,
        title: 'Rede Social R3E',
        backgroundColor: AppColors.cF1C400,
        style: TextFontStyle.textStyle18c000000Nunitow700,

        actions: [
          NotificationBadge(notificationCount: 3, onTap: () {}),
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
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        physics: ClampingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            UIHelper.verticalSpace(10.h),
            Text('Social', style: TextFontStyle.textStyle24c101820NunitoW700),
            UIHelper.verticalSpace(5.h),
            Text(
              'Partilhe boas práticas, aprenda com os colegas e fique a par das iniciativas da empresa.',
              style: TextFontStyle.textStyle15c101820NunitoSansW400,
            ),
            UIHelper.verticalSpace(20.h),

            Text(
              'Criar publicação',
              style: TextFontStyle.textStyle15c101820NunitoW700,
            ),
            UIHelper.verticalSpace(10.h),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  side: BorderSide(width: 1.w, color: AppColors.c8F9098),
                  borderRadius: BorderRadius.circular(15.r),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Escreva algo para partilhar com os seus colegas...',
                    style: TextFontStyle.textStyle15c101820NunitoSansW400
                        .copyWith(color: AppColors.cB4B6B4),
                  ),
                  UIHelper.verticalSpace(10.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SvgPicture.asset(
                        Assets.icons.fileImage,
                        width: 30.w,
                        height: 30.h,
                        fit: BoxFit.none,
                      ),
                      UIHelper.horizontalSpace(10.h),
                      Text(
                        'Adicione uma fotografia ou vídeo',
                        style: TextFontStyle.textStyle13c101820NunitoSansW600
                            .copyWith(decoration: TextDecoration.underline),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            UIHelper.verticalSpace(10.h),

            CustomButton(
              buttonName: 'Publicar',
              onPressed: () {
                showCustomDialog(
                  titleAlign: TextAlign.center,
                  subTitleAlign: TextAlign.justify,
                  context: context,

                  icon: Assets.icons.checkCircleGreenBg,
                  title: 'Publicação enviada com sucesso!',
                  subTitle:
                      'A sua publicação ficará disponível assim que for aprovada pelo moderador. Receberá uma notificação assim que for aprovada ou, caso seja rejeitada, com o motivo correspondente.',

                  button2Text: 'Voltar',

                  button2Action: () {
                    NavigationService.goBack;
                  },
                  titleTextStyle: TextFontStyle.textStyle24cF1C400NunitoW700
                      .copyWith(color: AppColors.c28A745),
                );
              },
              borderRadius: 15.r,
              side: BorderSide.none,
              color: AppColors.cF1C400,
              textStyle: TextFontStyle.textStyle16c101820NunitoW800,
            ),

            UIHelper.verticalSpace(30.h),

            // Three Tab bar Widget
            SocialNewsTabBarWidget(),

            UIHelper.verticalSpace(10.h),

            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 10,
              itemBuilder: (_, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: SocialNewsViewWidget(
                    image: Assets.images.avatar.path,
                    name: 'Hélder Simões',
                    desination: 'Colaborador',
                    time: '09:35',
                    description:
                        'Mais uma formação concluída! Aprender e aplicar para um ambiente de trabalho mais seguro.',
                    onboardImageList: Assets.images.userImage.path,
                    favoriteText: '30',
                    commentsText: '1',
                  ),
                );
              },
            ),

            UIHelper.verticalSpace(15.h),
          ],
        ),
      ),
    );
  }
}
