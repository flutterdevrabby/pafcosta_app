/* import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/constants/text_font_style.dart';

import '../../../gen/colors.gen.dart';

class NotificationWidget extends StatelessWidget {
  final String title;
  final String subTitle;
  const NotificationWidget({
    super.key,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cFFFFFF,
        borderRadius: BorderRadius.circular(15.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 20.r,
          child: Icon(Icons.notification_add_rounded),
        ),
        title: Text(title, style: TextFontStyle.textStyle16c101820NunitoW700),
        subtitle: Text(
          subTitle,
          style: TextFontStyle.textStyle16c101820NunitoW400,
        ),
      ),
    );
  }
}
 */