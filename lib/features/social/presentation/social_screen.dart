import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';
import 'package:pafcosta/common_widgets/waiting_widget.dart';
import 'package:pafcosta/helpers/loading_helper.dart';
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
import '../../../provider/social_media_provider.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../data/model/get_social_post_model.dart';
import '../widgets/create_publication_widget.dart';
import '../widgets/social_all_widget.dart';
import '../widgets/social_company_widget.dart';
import '../widgets/social_trends_widget.dart';

class SocialScreen extends StatefulWidget {
  const SocialScreen({super.key});

  @override
  State<SocialScreen> createState() => _SocialScreenState();
}

class _SocialScreenState extends State<SocialScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _inputController = TextEditingController();

  late TabController _tabController;
  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;

      // Reset both filters
      bool? isCompany;
      bool? trendings;

      // Set the correct filter based on tab
      if (_tabController.index == 1) {
        isCompany = true;
      } else if (_tabController.index == 2) {
        trendings = true;
      }

      // Call the API with the new filters
      getSocailPostRxObj
          .getSocialPostRx(isCompany: isCompany, trendings: trendings)
          .waitingForFutureWithoutBg();
    });

    // Initial load for "Tudo"
    getSocailPostRxObj.getSocialPostRx();
  }

  final ValueNotifier<List<XFile>> imageListNotifier = ValueNotifier([]);

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        endDrawer: const CustomDrawerWidget(),
        appBar: CustomAppBar(
          title: 'Rede Social R3E',
          automaticallyImplyLeading: false,
        ),
        body: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 15.w),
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

              //     CustomImgePicked(imageListNotifier: imageListNotifier),
              CreatePublicationWidget(inputController: _inputController),

              UIHelper.verticalSpace(10.h),

              CustomButton(
                buttonName: 'Publicar',
                onPressed: () {
                  var provider = Provider.of<SocialMediaProvider>(
                    context,
                    listen: false,
                  );

                  log('lenth: ${provider.selectedImages.length.toString()}');

                  submitPostRxObj
                      .submitPostRx(
                        title: '',
                        content: _inputController.text.toString(),
                        files: imageListNotifier.value,
                      )
                      .waitingForFutureWithoutBg()
                      .then((success) {
                        if (success) {
                          //Clear media file
                          provider.cleanAll();
                          // Text input field will clear
                          _inputController.clear();

                          showCustomDialog(
                            titleAlign: TextAlign.center,
                            subTitleAlign: TextAlign.justify,
                            // ignore: use_build_context_synchronously
                            context: context,
                            icon: Assets.icons.checkCircleGreenBg,
                            title: 'Publicação enviada com sucesso!',
                            subTitle:
                                'A sua publicação ficará disponível assim que for aprovada pelo moderador. Receberá uma notificação assim que for aprovada ou, caso seja rejeitada, com o motivo correspondente.',
                            button2Text: 'Voltar',
                            button2Action: () {
                              NavigationService.goBack;
                            },
                            titleTextStyle: TextFontStyle
                                .textStyle24cF1C400NunitoW700
                                .copyWith(color: AppColors.c28A745),
                          );
                        }
                      });
                },
                borderRadius: 15.r,
                side: BorderSide.none,
                color: AppColors.cF1C400,
                textStyle: TextFontStyle.textStyle16c101820NunitoW800,
              ),

              UIHelper.verticalSpace(30.h),
              //    Three Tab bar Widget
              Container(
                decoration: ShapeDecoration(
                  color: AppColors.cFFFFFF,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                ),
                child: TabBar(
                  controller: _tabController,
                  physics: NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  labelPadding: EdgeInsets.zero,

                  labelStyle: TextFontStyle.textStyle16c101820NunitoW700,

                  unselectedLabelStyle:
                      TextFontStyle.textStyle16c101820NunitoW400,

                  indicator: ShapeDecoration(
                    color: AppColors.cF1C400,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                  ),
                  tabs: const [
                    Tab(text: 'Tudo'),
                    Tab(text: 'Empresa'),
                    Tab(text: 'Tendências'),
                  ],
                ),
              ),

              SizedBox(
                height: MediaQuery.of(context).size.height,
                child: TabBarView(
                  physics: NeverScrollableScrollPhysics(),
                  controller: _tabController,
                  children: [
                    // SocialAllWidget
                    fetchDataApis<GetSocialPostModel>(
                      stream: getSocailPostRxObj.getSocialPostRxStream,
                      builder:
                          (data) => ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: data.data?.length,
                            itemBuilder: (_, index) {
                              final dataItem = data.data?[index];
                              return Padding(
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                child: SocialAllWidget(
                                  id: dataItem!.id!,
                                  isLiked: dataItem.currentUserLiked ?? false,
                                  isBooked:
                                      dataItem.currentUserFavorited ?? false,
                                  index: dataItem.id!,
                                  authorPhoto: dataItem.author?.avatar ?? '',
                                  name: dataItem.author?.name ?? '',
                                  desination:
                                      dataItem.author?.designation ?? '',
                                  time: dataItem.createdAt.toString(),
                                  description: dataItem.content ?? '',
                                  likeCount: dataItem.likes!,
                                  commentsCount: dataItem.commentsCount!,
                                  onboardImageVideoList:
                                      dataItem.onboardImageVideoList ?? [],
                                ),
                              );
                            },
                          ),
                    ),

                    // SocialCompanyWidget
                    fetchDataApis<GetSocialPostModel>(
                      stream: getSocailPostRxObj.getSocialPostRxStream,
                      builder:
                          (data) => ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: data.data?.length,
                            itemBuilder: (_, index) {
                              final dataItem = data.data?[index];

                              return Padding(
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                child: SocialCompanyWidget(
                                  id: dataItem!.id!,
                                  isLiked: dataItem.currentUserLiked ?? false,
                                  isBooked:
                                      dataItem.currentUserFavorited ?? false,
                                  index: dataItem.id!,
                                  authorPhoto: dataItem.author?.avatar ?? '',
                                  name: dataItem.author?.name ?? '',
                                  desination:
                                      dataItem.author?.designation ?? '',
                                  time: dataItem.createdAt.toString(),
                                  description: dataItem.content ?? '',
                                  likeCount: dataItem.likes!,
                                  commentsCount: dataItem.commentsCount!,
                                  onboardImageVideoList:
                                      dataItem.onboardImageVideoList ?? [],
                                ),
                              );
                            },
                          ),
                    ),

                    // SocialTrendsWidget
                    fetchDataApis<GetSocialPostModel>(
                      stream: getSocailPostRxObj.getSocialPostRxStream,
                      builder:
                          (data) => ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: data.data?.length,
                            itemBuilder: (_, index) {
                              final dataItem = data.data?[index];
                              return Padding(
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                child: SocialTrendsWidget(
                                  id: dataItem!.id!,
                                  isLiked: dataItem.currentUserLiked ?? false,
                                  isBooked:
                                      dataItem.currentUserFavorited ?? false,
                                  index: dataItem.id!,
                                  authorPhoto: dataItem.author?.avatar ?? '',
                                  name: dataItem.author?.name ?? '',
                                  desination:
                                      dataItem.author?.designation ?? '',
                                  time: dataItem.createdAt.toString(),
                                  description: dataItem.content ?? '',
                                  likeCount: dataItem.likes!,
                                  commentsCount: dataItem.commentsCount!,
                                  onboardImageVideoList:
                                      dataItem.onboardImageVideoList ?? [],
                                ),
                              );
                            },
                          ),
                    ),
                  ],
                ),
              ),
              UIHelper.verticalSpaceExtraLarge,
            ],
          ),
        ),
      ),
    );
  }
}

Widget fetchDataApis<T>({
  required Stream<T> stream,
  required Widget Function(T data) builder,
}) {
  return StreamBuilder<T>(
    stream: stream,
    builder: (_, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return WaitingWidget();
      } else if (snapshot.hasError) {
        return Center(child: Text('Something went wrong'));
      } else if (snapshot.hasData) {
        return builder(snapshot.data as T);
      } else {
        return SizedBox.shrink();
      }
    },
  );
}
