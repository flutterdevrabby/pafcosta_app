import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../provider/social_news_view_provider.dart';

class SocialNewsViewWidget extends StatefulWidget {
  final String image;
  final String name;
  final String time;
  final String desination;
  final String description;
  final String onboardImageList;
  final String favoriteText;
  final String commentsText;
  final int index;

  const SocialNewsViewWidget({
    super.key,
    required this.image,
    required this.name,
    required this.time,
    required this.desination,
    required this.description,
    required this.onboardImageList,
    required this.favoriteText,
    required this.commentsText,
    required this.index,
  });

  @override
  State<SocialNewsViewWidget> createState() => _SocialNewsViewWidgetState();
}

class _SocialNewsViewWidgetState extends State<SocialNewsViewWidget> {
  final CarouselSliderController _carouselController =
      CarouselSliderController();
  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
      decoration: ShapeDecoration(
        color: AppColors.cFFFFFF,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.r),
        ),
        shadows: [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 13.r,
            offset: Offset(-3.w, 7.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              //User Image
              Container(
                width: 35.w,
                height: 35.h,
                decoration: ShapeDecoration(
                  image: DecorationImage(
                    image: AssetImage(widget.image),
                    fit: BoxFit.cover,
                  ),
                  shape: OvalBorder(),
                ),
              ),

              UIHelper.horizontalSpace(10.w),

              Column(
                spacing: 5.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //Name
                  Text(
                    widget.name,
                    style: TextFontStyle.textStyle15c101820NunitoW700,
                  ),
                  //Desination
                  Text(
                    widget.desination,
                    style: TextFontStyle.textStyle13c101820NunitoSansW400,
                  ),
                ],
              ),
              Spacer(),
              //Time
              Text(
                widget.time,
                style: TextFontStyle.textStyle10c8F9098NunitoSansW400,
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),
          //Description
          Text(
            widget.description,
            style: TextFontStyle.textStyle15c101820NunitoSansW400,
          ),
          UIHelper.verticalSpace(10.h),
          CarouselSlider.builder(
            itemCount: 3,
            carouselController: _carouselController,
            itemBuilder: (_, itemIndex, pageViewIndex) {
              return Container(
                width: 1.sw,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  image: DecorationImage(
                    image: AssetImage(widget.onboardImageList),
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
            options: CarouselOptions(
              height: 200.h,
              autoPlay: true,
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
          Center(
            child: SmoothPageIndicator(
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
          ),

          UIHelper.verticalSpace(20.h),

          Consumer<SocialNewsViewProvider>(
            builder: (context, provider, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      provider.toogleUpdateFavorite();
                    },
                    child: SvgPicture.asset(
                      provider.isFavorite
                          ? Assets.icons.checkHeart
                          : Assets.icons.uncheckedHeart,
                      width: 30.w,
                      height: 30.h,
                      fit: BoxFit.none,
                    ),
                  ),

                  UIHelper.horizontalSpace(2.w),
                  Text(
                    widget.favoriteText,
                    style: TextFontStyle.textStyle15c000000NunitoW400,
                  ),

                  // Comments
                  UIHelper.horizontalSpace(10.w),
                  InkWell(
                    onTap: () {
                      Map<String, dynamic> userData = {
                        'userImage': Assets.images.avatar.path,
                        'name': 'Manuel Martins',
                        'desigination': 'Responsável de segurança',
                        'description':
                            'Boa iniciativa para promover a segurança de todos.',
                        'time': '13:31',
                      };

                      NavigationService.navigateToWithArgs(
                        Routes.commentScreen,
                        userData,
                      );
                    },
                    child: SvgPicture.asset(
                      Assets.icons.comments,
                      width: 30.w,
                      height: 30.h,
                      fit: BoxFit.none,
                    ),
                  ),
                  UIHelper.horizontalSpace(2.w),
                  Text(
                    widget.commentsText,
                    style: TextFontStyle.textStyle15c000000NunitoW400,
                  ),

                  Spacer(),
                  InkWell(
                    onTap: () {
                      provider.toogleUpdateBookmark();
                    },
                    child: SvgPicture.asset(
                      provider.isBookmark
                          ? Assets.icons.checkedBookmark
                          : Assets.icons.uncheckedBookmark,
                      width: 30.w,
                      height: 30.h,
                      fit: BoxFit.none,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
