import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:pafcosta/common_widgets/custom_cached_network_image.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/helpers/loading_helper.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../networks/api_acess.dart';
import '../../../provider/social_news_view_provider.dart';
import '../data/model/get_social_post_model.dart';

// Tudo that means Instead of english =>> All
class SocialAllWidget extends StatefulWidget {
  final int id;
  final String authorPhoto;
  final String name;
  final String time;
  final String desination;
  final String description;
  final List<OnboardImageVideo>? onboardImageVideoList;
  final int likeCount;
  final int commentsCount;
  final int index;
  final bool isLiked;
  final bool isBooked;



  const SocialAllWidget({
    super.key,
    required this.authorPhoto,
    required this.name,
    required this.time,
    required this.desination,
    required this.description,
    required this.onboardImageVideoList,
    required this.likeCount,
    required this.commentsCount,
    required this.index,
    required this.isLiked,
    required this.id,
    required this.isBooked,
  
  });

  @override
  State<SocialAllWidget> createState() => _SocialAllWidgetState();
}

class _SocialAllWidgetState extends State<SocialAllWidget> {
  final CarouselSliderController _carouselController =
      CarouselSliderController();
  int _currentIndex = 0;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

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
              ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: CustomCachedNetworkImage(
                  imageUrl: widget.authorPhoto,
                  width: 35.w,
                  height: 35.h,
                ),
              ),

              UIHelper.horizontalSpace(10.w),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //Name
                  Text(
                    widget.name,
                    style: TextFontStyle.textStyle15c101820NunitoW700,
                  ),
                  //Designation
                  Text(
                    widget.desination,
                    style: TextFontStyle.textStyle13c101820NunitoSansW400,
                  ),
                ],
              ),
              Spacer(),
              //Time
              Text(
                DateFormat.Hm().format(DateTime.parse(widget.time)),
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

          (widget.onboardImageVideoList == null ||
                  widget.onboardImageVideoList!.isEmpty)
              ? ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: Image.asset(
                  Assets.images.noImageAvailable.path,
                  height: 200.h,
                  width: 1.sw,
                  fit: BoxFit.cover,
                ),
              )
              : CarouselSlider.builder(
                itemCount: widget.onboardImageVideoList?.length,
                carouselController: _carouselController,
                itemBuilder: (_, itemIndex, pageViewIndex) {
                  final onboardImageItem =
                      widget.onboardImageVideoList?[itemIndex];
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: CustomCachedNetworkImage(
                      imageUrl: onboardImageItem?.imageUrl ?? '',
                      width: 1.sw,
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
                      _pageController.jumpToPage(
                        index,
                      ); // Keep PageController in sync
                    });
                  },
                  scrollDirection: Axis.horizontal,
                ),
              ),

          UIHelper.verticalSpace(20.h),

          Center(
            child: SmoothPageIndicator(
              controller: _pageController, // Use the one created in initState
              count: widget.onboardImageVideoList?.length ?? 0,
              effect: WormEffect(
                dotHeight: 8.h,
                dotWidth: 8.w,
                activeDotColor: AppColors.cF1C400,
              ),
              onDotClicked: (index) {
                _carouselController.animateToPage(index);
                setState(() {
                  _currentIndex = index;
                  _pageController.jumpToPage(index);
                });
              },
            ),
          ),

          UIHelper.verticalSpace(20.h),

          Consumer<SocialNewsViewProvider>(
            builder: (context, provider, child) {
              final postId = widget.id;

              final isLiked = provider.isPostLiked(postId, widget.isLiked);
              int likeCount =
                  widget.likeCount +
                  (isLiked && !widget.isLiked ? 1 : 0) -
                  (!isLiked && widget.isLiked ? 1 : 0);

              final isBooked = provider.isPostBookmarked(
                postId,
                widget.isBooked,
              );

              return Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () async {
                      provider.togglePostLike(postId); // Optimistic UI
                      await postLikeRxObj.postLikeRx(id: postId);
                      // Optionally update provider based on API response here
                    },
                    child: SvgPicture.asset(
                      isLiked
                          ? Assets.icons.checkHeart
                          : Assets.icons.uncheckedHeart,
                      width: 30.w,
                      height: 30.h,
                      fit: BoxFit.none,
                    ),
                  ),

                  UIHelper.horizontalSpace(2.w),

                  Text(
                    likeCount.toString(),
                    style: TextFontStyle.textStyle15c000000NunitoW400,
                  ),

                  UIHelper.horizontalSpace(10.w),

                  InkWell(
                    onTap: () async {
                      await getCommentsRxObj
                          .getCommentsRx(id: widget.id)
                          .waitingForFutureWithoutBg()
                          .then((success) {
                            if (success) {
                              NavigationService.navigateToWithArgs(
                                Routes.commentScreen,
                                {'id': widget.id},
                              );
                            }
                          });
                      NavigationService.navigateToWithArgs(
                        Routes.commentScreen,
                        {'id': widget.id},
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
                    widget.commentsCount == 0
                        ? ''
                        : widget.commentsCount.toString(),
                    style: TextFontStyle.textStyle15c000000NunitoW400,
                  ),

                  Spacer(),

                  InkWell(
                    onTap: () async {
                      provider.togglePostBookmark(postId);
                      await postBookmarkRxObj.postBookmarkRx(id: postId);
                    },
                    child: SvgPicture.asset(
                      isBooked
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
