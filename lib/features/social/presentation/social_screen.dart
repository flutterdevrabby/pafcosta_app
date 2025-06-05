import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';
import 'package:pafcosta/helpers/loading_helper.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_alert_dialog.dart';
import '../../../common_widgets/custom_appbar.dart';
import '../../../common_widgets/custom_body_text_widget.dart';
import '../../../common_widgets/loading_indicators.dart';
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

              CreatePublicationWidget(inputController: _inputController),

              UIHelper.verticalSpace(10.h),

              CustomButton(
                buttonName: 'Publicar',
                onPressed: () {
                  var provider = Provider.of<SocialMediaProvider>(
                    context,
                    listen: false,
                  );
                  //log(provider.mediaList.map((file) => file.path).toList().toString());

                  submitPostRxObj
                      .submitPostRx(
                        title: '',
                        content: _inputController.text,
                        files:
                            provider.mediaList
                                .map((xfile) => File(xfile.path))
                                .toList(),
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
                  // ✅ Color for selected tab
                  labelColor: AppColors.c101820,

                  // ✅ Color for unselected tab
                  unselectedLabelColor: AppColors.c101820,

                  // ✅ Style for selected tab
                  labelStyle: TextFontStyle.textStyle16c101820NunitoW700,

                  // ✅ Style for unselected tab
                  unselectedLabelStyle:
                      TextFontStyle.textStyle16c101820NunitoW400,

                  // ✅ Selected Tab Indicator Background Color when any Tab is selected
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
                    StreamBuilder<GetSocialPostModel>(
                      stream: getSocailPostRxObj.getSocialPostRxStream,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          // Show loading spinner while waiting for data
                          return loadingIndicatorCircle();
                        } else if (snapshot.hasError) {
                          // Show error widget or message
                          return Center(child: Text('Error loading posts'));
                        } else if (!snapshot.hasData ||
                            snapshot.data!.data == null ||
                            snapshot.data!.data!.isEmpty) {
                          // No data available
                          return Center(child: Text('No posts available'));
                        } else if (snapshot.hasData) {
                          return ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: snapshot.data?.data?.length,
                            itemBuilder: (_, index) {
                              final dataItem = snapshot.data?.data?[index];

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
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                    ),
                    // SocialCompanyWidget
                    StreamBuilder<GetSocialPostModel>(
                      stream: getSocailPostRxObj.getSocialPostRxStream,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return loadingIndicatorCircle();
                        }
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          // Show loading spinner while waiting for data
                          return loadingIndicatorCircle();
                        } else if (snapshot.hasError) {
                          // Show error widget or message
                          return Center(child: Text('Error loading posts'));
                        } else if (!snapshot.hasData ||
                            snapshot.data!.data == null ||
                            snapshot.data!.data!.isEmpty) {
                          // No data available
                          return Center(child: Text('No posts available'));
                        } else if (snapshot.hasData) {
                          return ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: snapshot.data?.data?.length,
                            itemBuilder: (_, index) {
                              final dataItem = snapshot.data?.data?[index];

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
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                    ),
                    // SocialTrendsWidget
                    StreamBuilder<GetSocialPostModel>(
                      stream: getSocailPostRxObj.getSocialPostRxStream,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return loadingIndicatorCircle();
                        }
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          // Show loading spinner while waiting for data
                          return loadingIndicatorCircle();
                        } else if (snapshot.hasError) {
                          // Show error widget or message
                          return Center(child: Text('Error loading posts'));
                        } else if (!snapshot.hasData ||
                            snapshot.data!.data == null ||
                            snapshot.data!.data!.isEmpty) {
                          // No data available
                          return Center(child: Text('No posts available'));
                        } else if (snapshot.hasData) {
                          return ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: snapshot.data?.data?.length,
                            itemBuilder: (_, index) {
                              final dataItem = snapshot.data?.data?[index];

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
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                    ),
                  ],
                ),
              ),
              UIHelper.verticalSpace(20.h),
            ],
          ),
        ),
      ),
    );
  }
}
