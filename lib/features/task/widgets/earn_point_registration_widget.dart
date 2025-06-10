import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

import '../../../common_widgets/custom_button.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';

class EarnPointRegistrationWidget extends StatefulWidget {
  final String points;
  final String title;
  final int id;
  //  final VoidCallback onPressed;

  const EarnPointRegistrationWidget({
    super.key,
    required this.points,
    required this.title,
    required this.id,
    // required this.onPressed,
  });

  @override
  State<EarnPointRegistrationWidget> createState() =>
      _EarnPointRegistrationWidgetState();
}

class _EarnPointRegistrationWidgetState
    extends State<EarnPointRegistrationWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
      decoration: ShapeDecoration(
        color: AppColors.cffffff,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.r),
        ),
        shadows: [
          BoxShadow(
            color: const Color(0x0C000000),
            blurRadius: 13.r,
            offset: Offset(-3.w, 7.h),
          ),
        ],
      ),
      child: Row(
        spacing: 10.w,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Points
                Container(
                  decoration: ShapeDecoration(
                    color: AppColors.cF6F6F6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 5.h,
                  ),
                  child: Text(
                    widget.points,
                    style: TextFontStyle.textStyle13c101820NunitoSansW400,
                  ),
                ),
                UIHelper.verticalSpace(10.h),

                Text(
                  widget.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextFontStyle.textStyle15c101820NunitoSansW400,
                ),
              ],
            ),
          ),

          //  Button
          CustomButton(
            buttonName: 'Registar',
            onPressed: () {
              NavigationService.navigateToWithArgs(
                Routes.recordEvidanceScreen,
                {'id': widget.id, 'title': widget.title},
              );
            },

            textStyle: TextFontStyle.textStyle16c101820NunitoW800,
            color: AppColors.cF1C400,
            borderRadius: 15.r,
            side: BorderSide.none,
            width: 100.w,
            height: 50.h,
          ),
        ],
      ),
    );
  }
}
