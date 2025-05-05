import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';
import 'package:pafcosta/common_widgets/custom_text_form_field.dart';
import 'package:pafcosta/common_widgets/loading_indicators.dart';
import 'package:pafcosta/constants/app_constants.dart';
import 'package:pafcosta/helpers/di.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_appbar.dart';
import '../../../common_widgets/media_picker_widget.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_acess.dart';
import '../../../provider/media_picker_provider.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../data/model/get_social_post_model.dart';
import '../widgets/social_news_tab_bar_widget.dart';
import '../widgets/social_news_view_widget.dart';
import '../widgets/video_player_widget.dart';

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
    getSocailPostRxObj.getSocialPostRx();
  }

  @override
  Widget build(BuildContext context) {
    final mediaProvider = Provider.of<MediaPickerProvider>(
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
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  side: BorderSide(width: 1.w, color: AppColors.c8F9098),
                  borderRadius: BorderRadius.circular(15.r),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextFormField(
                    hintText:
                        'Escreva algo para partilhar com os seus colegas...',
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    controller: _inputController,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.done,
                    border: OutlineInputBorder(borderSide: BorderSide.none),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    maxLines: 3,
                  ),

                  ///
                  UIHelper.verticalSpace(10.h),

                  Consumer<MediaPickerProvider>(
                    builder: (context, provider, child) {
                      double screenWidth = 1.sw;
                      double itemWidth = 180.w;
                      int crossAxisCount = screenWidth ~/ itemWidth;
                      //  Minimum show 1 item
                      if (crossAxisCount == 0) crossAxisCount = 1;
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15.w),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: provider.mediaList.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: crossAxisCount,
                                crossAxisSpacing: 10.w,
                                mainAxisSpacing: 20.h,
                                childAspectRatio: itemWidth / 100.h,
                              ),
                          itemBuilder: (_, index) {
                            var data = provider.mediaList[index];
                            /*  if (mediaProvider.fileExtension == 'mp4') {
                              return VideoPlayerWidget(
                                fileVideoIndex: File(data.path),
                              );
                            } */
                            return Stack(
                              clipBehavior: Clip.none,
                              children: [
                                mediaProvider.fileExtension == 'mp4'
                                    ? ClipRRect(
                                      borderRadius: BorderRadius.circular(15.r),
                                      child: VideoPlayerWidget(
                                        fileVideoIndex: File(data.path),
                                      ),
                                    )
                                    : ClipRRect(
                                      borderRadius: BorderRadius.circular(15.r),
                                      child: Image.file(
                                        File(data.path),
                                        fit: BoxFit.cover,
                                        width: itemWidth,
                                        height: 100.h,
                                      ),
                                    ),

                                Positioned(
                                  right: -20.w,
                                  top: -30.h,
                                  child: IconButton(
                                    iconSize: 25.sp,
                                    color: Colors.red,
                                    onPressed: () {
                                      log('tapped me $index');
                                      provider.cleanMedia(index);
                                    },
                                    icon: Icon(Icons.cancel),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      );
                    },
                  ),

                  UIHelper.verticalSpace(10.h),

                  InkWell(
                    onTap: () async {
                      await showModalBottomSheet(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15.r),
                            topRight: Radius.circular(15.r),
                          ),
                        ),
                        context: context,
                        builder: (_) {
                          return MediaPickerWidget(
                            onTap: (int index) {
                              if (index == 0) {
                                final provider =
                                    Provider.of<MediaPickerProvider>(
                                      context,
                                      listen: false,
                                    );
                                provider.captureImage();
                              } else if (index == 1) {
                                mediaProvider.galleryImage();
                              }
                            },
                          );
                        },
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      child: Row(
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
                            style: TextFontStyle
                                .textStyle13c101820NunitoSansW600
                                .copyWith(decoration: TextDecoration.underline),
                          ),
                        ],
                      ),
                    ),
                  ),

                  UIHelper.verticalSpace(10.h),
                ],
              ),
            ),

            UIHelper.verticalSpace(10.h),

            CustomButton(
              buttonName: 'Publicar',
              onPressed: () {
                //  log(mediaProvider.mediaList.map((e) => Text(e)).toList());

                for (var e in mediaProvider.mediaList) {
                  log(e.toString());
                }
                /*  showCustomDialog(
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
                ); */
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
                
                  List<GetSocialPostModel> modelList = [];
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: modelList.length,
                    itemBuilder: (_, index) {
                      var dataItem = modelList[index];
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 20.h),
                        child: SocialNewsViewWidget(
                          index: index,
                          authorPhoto: dataItem.author?.avatar ?? '',
                          name: dataItem.author?.name ?? '',
                          desination: 'Colaborador',
                          time: '09:35',
                          description: dataItem.content ?? '',
                          onboardImageList: dataItem.images ?? [],
                          likeCount: dataItem.likes!,
                          commentsCount: dataItem.commentsCount!,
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
