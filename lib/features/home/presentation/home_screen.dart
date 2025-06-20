import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';
import 'package:pafcosta/common_widgets/custom_cached_network_image.dart';
import 'package:pafcosta/common_widgets/waiting_widget.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/features/home/data/rx_get/model/home_model.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../constants/app_constants.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/di.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_acess.dart';
import '../widgets/custom_drawer_widget.dart';
import '../widgets/level_card_widget.dart';
import '../widgets/news_onboarding_card_widget.dart';
import '../widgets/point_card_widget.dart';
import '../widgets/ranking_card_widget.dart';
import '../widgets/task_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CarouselSliderController _carouselController =
      CarouselSliderController();
  int _currentIndex = 0;
  String avatar = '';
  @override
  void initState() {
    super.initState();

    // All Task will show from this apis == Registration Task
    coreTaskRxObj.coreTask(userId: appData.read(kKeyUserId));

    // This is Home screen and Edit Profile screen  is same apis
    homeRxObj.homeRx(userId: appData.read(kKeyUserId)).then((response) {
      setState(() {
        avatar = response.data?.avatar ?? '';
      });
    });

    rankingLevelRxObj.rankingLevelRx(userId: appData.read(kKeyUserId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        title: 'Início',
        leading: InkWell(
          onTap: () {
            NavigationService.navigateTo(Routes.myProfileScreen);
          },
          child: Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: CircleAvatar(
              radius: 10.r,
              backgroundColor: Colors.transparent,
              child: ClipOval(
                child: CustomCachedNetworkImage(
                  imageUrl: avatar,
                  width: 40.w,
                  height: 40.h,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        physics: ClampingScrollPhysics(),
        padding: EdgeInsets.only(bottom: 130.h),
        child: StreamBuilder<HomeModel>(
          stream: homeRxObj.homeRxStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Align(
                alignment: Alignment.center,
                child: Center(child: WaitingWidget()),
              );
            } else if (snapshot.hasData) {
              var userData = snapshot.data?.data;
              return Column(
                children: [
                  SizedBox(
                    height: 410.h,
                    child: Stack(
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
                                // 'Olá, João',
                                userData?.name ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextFontStyle
                                    .textStyle32c101820Nunitow700
                                    .copyWith(color: AppColors.c000000),
                              ),
                              Text(
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                ' Venha acumular mais pontos',
                                style: TextFontStyle
                                    .textStyle18c000000NunitoSansW700
                                    .copyWith(
                                      color: AppColors.c000000,
                                      fontWeight: FontWeight.w400,
                                    ),
                              ),
                            ],
                          ),
                        ),

                        Positioned(
                          top: 90.h,
                          left: 0,
                          right: 0,
                          child: PointCardWidget(),
                        ),

                        Positioned(
                          top: 220.h,
                          left: 0,
                          right: 0,
                          child: LevelCardWidget(
                            currentLevel:
                                userData?.userEvolution?.currentLevel ?? '',
                            levelBadge:
                                userData?.userEvolution?.levelBadge ?? '',
                            pointsNextLevel:
                                userData?.userEvolution?.pointsToNextLevel ??
                                '',
                            lastAchievementDate:
                                userData?.userEvolution?.lastAchievementDate ??
                                '',
                            progressPercentage:
                                userData?.userEvolution?.progressPercentage ??
                                0.0,
                            totalPoints: userData?.totalPoints ?? '',
                          ),
                        ),
                      ],
                    ),
                  ),
                  UIHelper.verticalSpace(20.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: FittedBox(
                      child: Row(
                        spacing: 10.w,
                        children: [TaskCardWidget(), RankingCardWidget()],
                      ),
                    ),
                  ),

                  UIHelper.verticalSpace(20.h),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Novidades',
                          style: TextFontStyle.textStyle15c101820NunitoW700,
                        ),
                        InkWell(
                          onTap: () {
                            NavigationService.navigateToWithArgs(
                              Routes.navigationBarScreen,
                              {"index": 4},
                            );
                          },
                          child: Text(
                            'Ver mais',
                            style: TextFontStyle
                                .textStyle13c101820NunitoSansW600
                                .copyWith(decoration: TextDecoration.underline),
                          ),
                        ),
                      ],
                    ),
                  ),

                  UIHelper.verticalSpace(20.h),

                  CarouselSlider.builder(
                    itemCount:
                        (snapshot.data?.data?.latestSocialPosts?.length ?? 0)
                            .clamp(0, 3),
                    carouselController: _carouselController,
                    itemBuilder: (_, itemIndex, pageViewIndex) {
                      final post =
                          snapshot.data?.data?.latestSocialPosts?[itemIndex];
                      return NewsOnboardingCardWidget(
                        userProfileImage: post?.author?.avatar ?? '',
                        name: post?.author?.name ?? '',
                        desination: post?.author?.designation ?? '',
                        description: post?.content ?? '',
                        image: post?.featuredImage ?? '',
                      );
                    },
                    options: CarouselOptions(
                      height: 280.h,
                      viewportFraction: 1,
                      autoPlayInterval: Duration(seconds: 3),
                      onPageChanged: (index, reason) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                      scrollDirection: Axis.horizontal,
                    ),
                  ),

                  UIHelper.verticalSpace(20.h),
                  SmoothPageIndicator(
                    controller: PageController(initialPage: _currentIndex),
                    count: (snapshot.data?.data?.latestSocialPosts?.length ?? 0)
                        .clamp(0, 3),
                    effect: WormEffect(
                      dotHeight: 8.h,
                      dotWidth: 8.w,
                      activeDotColor: AppColors.cF1C400,
                    ),
                    onDotClicked: (index) {
                      _carouselController.animateToPage(index);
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
