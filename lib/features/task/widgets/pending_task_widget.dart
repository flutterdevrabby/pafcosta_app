import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

class PendingTaskWidget extends StatelessWidget {
  final String isStatus;
  final String title;
  final String points;
  final String subtitle;
  final String date;
  final Color color;

  const PendingTaskWidget({
    super.key,
    required this.isStatus,
    required this.title,
    required this.points,
    required this.subtitle,
    required this.date,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 3,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (_, index) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Text Widget
            Container(
              width: 1.sw,
              padding: EdgeInsets.symmetric(vertical: 5.h),
              decoration: ShapeDecoration(
                color: color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15.r),
                    topRight: Radius.circular(15.r),
                  ),
                ),
              ),
              child: Text(
                isStatus,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: TextFontStyle.textStyle10cFFFFFFNunitoSansw600,

                textAlign: TextAlign.center,
              ),
            ),

            UIHelper.verticalSpace(15.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Row(
                //  crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SvgPicture.asset(
                    Assets.icons.checkbox,
                    width: 18.w,
                    height: 18.h,
                    fit: BoxFit.none,
                  ),
                  UIHelper.horizontalSpace(10.w),
                  Expanded(
                    flex: 2,
                    child: Text(
                      title,
                      style: TextFontStyle.textStyle15c101820NunitoW700,
                    ),
                  ),
                  Spacer(),
                  Expanded(
                    flex: 2,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 5.w,
                        vertical: 12.h,
                      ),

                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                      ),
                      child: Text(
                        points,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        textAlign: TextAlign.start,
                        style: TextFontStyle.textStyle13c101820NunitoSansW400,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Text(
                subtitle,
                style: TextFontStyle.textStyle15c101820NunitoSansW400,
              ),
            ),
            UIHelper.verticalSpace(10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Text(
                DateFormat(
                  'dd MMMM yyyy',
                ).format(DateFormat('dd/MM/yyyy HH:mm:ss').parse(date)),

                style: TextFontStyle.textStyle10c101820NunitoSansW400,
              ),
            ),
            UIHelper.verticalSpace(10.h),
          ],
        );
      },
    );
  }
}
