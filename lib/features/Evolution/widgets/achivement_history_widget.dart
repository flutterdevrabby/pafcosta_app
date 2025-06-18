import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_cached_network_image.dart';

import '../../../constants/text_font_style.dart';
import '../../../helpers/ui_helpers.dart';

class AchivementHistoryWidget extends StatelessWidget {
  final String title;
  final String date;
  final String imageUrl;
  const AchivementHistoryWidget({
    super.key,
    required this.title,
    required this.date,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10.h),
      width: 1.sw,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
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
        spacing: 10.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextFontStyle.textStyle16c101820NunitoW700),
          Row(
            spacing: 5.w,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomCachedNetworkImage(
                imageUrl: imageUrl,
                height: 80.h,
                width: 80.w,
              ),

              UIHelper.horizontalSpace(10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Data da conquista',
                      style: TextFontStyle.textStyle16c101820NunitoW700,
                    ),
                    UIHelper.verticalSpace(5.h),
                    Text(
                      date,
                      style: TextFontStyle.textStyle15c101820NunitoW400,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
