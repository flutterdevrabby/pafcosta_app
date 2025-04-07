import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../task/widgets/notification_badges.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        title: 'Início',
        backgroundColor: AppColors.cF1C400,
        style: TextFontStyle.textStyle18c000000Nunitow700,
        leading: Padding(
          padding: EdgeInsets.only(left: 10.w),
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Assets.images.avatar.path),
              ),
            ),
          ),
        ),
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
        physics: ClampingScrollPhysics(),
        child: Column(
          children: [
            SizedBox(
              // color: Colors.red,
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
                          'Olá, João',
                          style: TextFontStyle.textStyle32c101820Nunitow700
                              .copyWith(color: AppColors.c000000),
                        ),
                        Text(
                          ' Venha acumular mais pontos',
                          style: TextFontStyle.textStyle18c000000NunitoSansW700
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
                    child: LevelCardWidget(),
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
                  Text(
                    'Ver mais',
                    style: TextFontStyle.textStyle13c101820NunitoSansW600
                        .copyWith(decoration: TextDecoration.underline),
                  ),
                ],
              ),
            ),

            UIHelper.verticalSpace(20.h),

            CarouselSlider.builder(
              itemCount: 3,
              carouselController: _carouselController,
              itemBuilder: (_, itemIndex, pageViewIndex) {
                return NewsOnboardingCardWidget();
              },
              options: CarouselOptions(
                height: 280.h,
                autoPlay: true,
                aspectRatio: 2,
                viewportFraction: 1,
                autoPlayInterval: Duration(seconds: 3),
                enlargeCenterPage: true,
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
              count: 3,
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
        ),
      ),
    );
  }
}
