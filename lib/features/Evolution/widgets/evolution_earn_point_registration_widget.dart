import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import '../../../common_widgets/custom_button.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';

class EvoluationEarnPointRegistrationWidget extends StatefulWidget {
  final String points;
  final String subtitle;
//  final VoidCallback onPressed;

  const EvoluationEarnPointRegistrationWidget({
    super.key,
    required this.points,
    required this.subtitle,
   // required this.onPressed,
  });

  @override
  State<EvoluationEarnPointRegistrationWidget> createState() =>
      _EvoluationEarnPointRegistrationWidgetState();
}

class _EvoluationEarnPointRegistrationWidgetState
    extends State<EvoluationEarnPointRegistrationWidget> {
  bool isChecked = false;

  void toggleChecked() {
    setState(() {
      isChecked = !isChecked;
    });
  }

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 25.w),
                  child: Container(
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
                ),
                UIHelper.verticalSpace( 8.h),

                Row(
                  children: [
                    InkWell(
                      onTap: toggleChecked,
                      child: Container(
                        width: 18.w,
                        height: 18.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6.r),
                          shape: BoxShape.rectangle,
                          border: Border.all(
                            color:
                                isChecked
                                    ? AppColors.cF1C400
                                    : AppColors.c8F9098,
                            width: 1.w,
                          ),
                          color:
                              isChecked
                                  ? AppColors.cF1C400
                                  : Colors.transparent,
                        ),
                        child: Icon(
                          isChecked ? Icons.check : null,
                          color: AppColors.cFFFFFF,
                          size: 10.sp,
                        ),
                      ),
                    ),
                    
                     UIHelper.horizontalSpace( 10.w),
                    // Subtitle
                    Expanded(
                      child: Text(
                        widget.subtitle,
                        style: TextFontStyle.textStyle15c101820NunitoSansW400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          //  Button
          CustomButton(
            buttonName: 'Registar',
            onPressed: (){
              NavigationService.navigateTo(Routes.recordEvidanceScreen);
            },
            //widget.onPressed,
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
