import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';
import 'package:pafcosta/common_widgets/loading_indicators.dart';
import 'package:pafcosta/constants/app_constants.dart';
import 'package:pafcosta/helpers/di.dart';
import 'package:provider/provider.dart';
import '../../../common_widgets/custom_alert_dialog.dart';
import '../../../common_widgets/custom_appbar.dart';
import '../../../common_widgets/custom_body_text_widget.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_acess.dart';
import '../../../provider/record_evidance_media_provider.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../data/model/get_social_post_model.dart';
import '../widgets/create_publication_widget.dart';
import '../widgets/social_news_tab_bar_widget.dart';
import '../widgets/social_news_view_widget.dart';

class SocialScreen extends StatefulWidget {
  const SocialScreen({super.key});

  @override
  State<SocialScreen> createState() => _SocialScreenState();
}

class _SocialScreenState extends State<SocialScreen> {
  final TextEditingController _inputController = TextEditingController();

  @override
  void initState() {
    super.initState();
    //  getSocailPostRxObj.getSocialPostRx();
  }

  @override
  Widget build(BuildContext context) {
    final mediaProvider = Provider.of<RecordEvidanceMediaProvider>(
      context,
      listen: false,
    );

    log("Token : ${appData.read(kKeyAccessToken)}");
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        title: 'Rede Social R3E',
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        physics: ClampingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Body Text 
            CustomBodyTextWidget(
              titleText: 'Social',
              subTitleText:
                  'Partilhe boas práticas, aprenda com os colegas e fique a par das iniciativas da empresa.',
            ),

            Text(
              'Criar publicação',
              style: TextFontStyle.textStyle15c101820NunitoW700,
            ),
            UIHelper.verticalSpace(10.h),

           ////
           ///
           CreatePublicationWidget(inputController: _inputController,),

            UIHelper.verticalSpace(10.h),

            CustomButton(
              buttonName: 'Publicar',
              onPressed: () async {
                await showCustomDialog(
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

            StreamBuilder<GetSocialPostModel>(
              stream: getSocailPostRxObj.getSocialPostRxStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return loadingIndicatorCircle();
                } else if (snapshot.hasData) {
                  GetSocialPostModel models = snapshot.data!;
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 10,
                    itemBuilder: (_, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 20.h),
                        child: SocialNewsViewWidget(
                          index: index,
                          authorPhoto: models.author?.avatar ?? '',
                          name: models.author?.name ?? '',
                          desination: 'Colaborador',
                          time: '09:35',
                          description: models.content ?? '',
                          onboardImageList: models.images ?? [],
                          likeCount: models.likes!,
                          commentsCount: models.commentsCount!,
                        ),
                      );
                    },
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),

            UIHelper.verticalSpaceExtraLarge,
          ],
        ),
      ),
    );
  }
}
