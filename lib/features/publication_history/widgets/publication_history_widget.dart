import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_cached_network_image.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

class PublicHistoryTileWidget extends StatelessWidget {
  final String historyStatus;
  final String time;
  final String image;
  final String content;


  final Color backgroundColor;
  const PublicHistoryTileWidget({
    super.key,

    required this.historyStatus,
    required this.time,
    required this.image,
    required this.content,


    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      decoration: ShapeDecoration(
        color: Colors.white,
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
          // Task Approve or Pending Widget
          Container(
            width: 1.sw,

            padding: EdgeInsets.symmetric(vertical: 5.h),
            decoration: ShapeDecoration(
              color: backgroundColor, // AppColors.c28A745,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15.r),
                  topRight: Radius.circular(15.r),
                ),
              ),
            ),

            child: Text(
              historyStatus,
              textAlign: TextAlign.center,
              style: TextFontStyle.textStyle10cFFFFFFNunitoSansw700,
            ),
          ),

          UIHelper.verticalSpace(18.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Text(
              time,
              style: TextFontStyle.textStyle13c101820NunitoSansW600,
            ),
          ),

          UIHelper.verticalSpace(8.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              spacing: 10.w,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15.r),
                  child: CustomCachedNetworkImage(imageUrl: 
                    image,
                    width: 80.w,
                    height: 60.h,
                
                  ),
                ),
                Text(
                  content,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 3,
                  style: TextFontStyle.textStyle13c101820NunitoSansW600,
                ),
              ],
            ),
          ),

          UIHelper.verticalSpace(15.h),
        ],
      ),
    );
  }
}
