import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_cached_network_image.dart';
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
  final String authorPhoto;
  final String name;
  final String time;
  final String desination;
  final String description;
  final List<String>? onboardImageList;
  final int likeCount;
  final int commentsCount;
  final int index;

  const SocialNewsViewWidget({
    super.key,
    required this.authorPhoto,
    required this.name,
    required this.time,
    required this.desination,
    required this.description,
    required this.onboardImageList,
    required this.likeCount,
    required this.commentsCount,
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
              //Author Image

              CustomCachedNetworkImage(
                imageUrl: widget.authorPhoto,
               width: 35.w,
                height: 35.h,
                 ),
             /*  Container(
                width: 35.w,
                height: 35.h,
                decoration: ShapeDecoration(
                  image: DecorationImage(
                    image: AssetImage(widget.authorPhoto),
                    fit: BoxFit.cover,
                  ),
                  shape: OvalBorder(),
                ),
              ), */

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
            itemCount: widget.onboardImageList?.length,
            carouselController: _carouselController,
            itemBuilder: (_, itemIndex, pageViewIndex) {
              final onboardImageItem =  widget.onboardImageList?[itemIndex];
              return Container(
                width: 1.sw,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  image: DecorationImage(
                    image: AssetImage(onboardImageItem.toString()),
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
                      provider.toogleUpdateFavorite(widget.index);
                    },
                    child: SvgPicture.asset(
                      provider.isFavorite.contains(widget.index)
                          ? Assets.icons.checkHeart
                          : Assets.icons.uncheckedHeart,
                      width: 30.w,
                      height: 30.h,
                      fit: BoxFit.none,
                    ),
                  ),

                  UIHelper.horizontalSpace(2.w),
                  Text(
                    widget.likeCount.toString(),
                    style: TextFontStyle.textStyle15c000000NunitoW400,
                  ),

                  // Comments
                  UIHelper.horizontalSpace(10.w),
                  InkWell(
                    onTap: () {
                      Map<String, dynamic> userData = {
                        'userImage': widget.authorPhoto,
                        'name': widget.name,
                        'desigination': widget.desination,
                        'description': widget.description,
                        'time': widget.time,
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
                    widget.commentsCount.toString(),
                    style: TextFontStyle.textStyle15c000000NunitoW400,
                  ),

                  Spacer(),
                  InkWell(
                    onTap: () {
                      provider.toogleUpdateBookmark(widget.index);
                    },
                    child: SvgPicture.asset(
                      provider.isBookmark.contains(widget.index)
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
