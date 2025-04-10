import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';
import 'package:pafcosta/common_widgets/custom_text_form_field.dart';
import 'package:pafcosta/helpers/navigation_service.dart';

import '../../../common_widgets/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../../task/widgets/notification_badges.dart';

class CommentScreen extends StatelessWidget {
  final String userImage;
  final String name;
  final String desigination;
  final String description;
  final String time;
  const CommentScreen({
    super.key,
    required this.userImage,
    required this.name,
    required this.desigination,
    required this.description,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        automaticallyImplyLeading: false,
        height: 60.h,
        backgroundColor: AppColors.cF1C400,
        title: 'Comentários',
        style: TextFontStyle.textStyle18c000000NunitoSansW700.copyWith(
          fontFamily: 'Nunito',
        ),
        leading: BackButton(
          color: AppColors.c000000,
          onPressed: () {
            NavigationService.goBack;
          },
        ),
        actions: [
          NotificationBadge(notificationCount: 3, onTap: () {}),
          UIHelper.horizontalSpace(5.w),
          Builder(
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
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
            width: 1.sw,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      width: 35.w,
                      height: 35.h,
                      decoration: ShapeDecoration(
                        image: DecorationImage(
                          image: AssetImage(userImage),
                          fit: BoxFit.cover,
                        ),
                        shape: OvalBorder(),
                      ),
                    ),

                    UIHelper.horizontalSpace(10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: TextFontStyle.textStyle15c101820NunitoW700,
                          ),
                          UIHelper.verticalSpace(3.h),
                          Text(
                            desigination,
                            style:
                                TextFontStyle.textStyle13c101820NunitoSansW600,
                          ),
                          UIHelper.verticalSpace(7.h),
                          Text(
                            description,
                            style: TextFontStyle.textStyle13c101820NunitoW400,
                          ),
                          UIHelper.verticalSpace(5.h),
                          Text(
                            time,
                            style: TextFontStyle.textStyle13c101820NunitoW400
                                .copyWith(
                                  color: AppColors.c8F9098,
                                  fontSize: 10.sp,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          ///
          CustomTextFormField(
            focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
            contentPadding: EdgeInsets.symmetric(
              vertical: 30.h,
              horizontal: 20.w,
            ),
            textInputAction: TextInputAction.done,
            enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
            suffixIcon: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: CustomButton(
                width: 0.w,
                height: 0.h,
                borderRadius: 15.r,
                side: BorderSide.none,
                color: AppColors.cF1C400,
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
                buttonName: 'Enviar',
                onPressed: () {
                  
                },
              ),
            ),
            fillColor: AppColors.cFFFFFF,
            filled: true,
            hintText: 'Escreva um comentário...',
            hintStyle: TextFontStyle.textStyle15cB4B6B4NunitoSansW400,
            border: OutlineInputBorder(borderSide: BorderSide.none),
          ),
        ],
      ),
    );
  }
}
