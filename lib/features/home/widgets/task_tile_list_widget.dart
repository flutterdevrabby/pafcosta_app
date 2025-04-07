import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/gen/colors.gen.dart';

import '../../../constants/text_font_style.dart';
import '../../../helpers/ui_helpers.dart';

class TaskTileListWidget extends StatefulWidget {
  final String points;
  final String subtitle;
  const TaskTileListWidget({
    super.key,
    required this.points,
    required this.subtitle,
  });

  @override
  State<TaskTileListWidget> createState() => _TaskTileListWidgetState();
}

class _TaskTileListWidgetState extends State<TaskTileListWidget> {
  bool isChecked = false;

  void toggleChecked() {
    setState(() {
      isChecked = !isChecked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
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
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
            child: Text(
              widget.points,
              style: TextFontStyle.textStyle13c101820NunitoSansW400,
            ),
          ),
        ),
        UIHelper.verticalSpace(5.h),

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
                    color: isChecked ? AppColors.cF1C400 : AppColors.c8F9098,
                    width: 1.w,
                  ),
                  color: isChecked ? AppColors.cF1C400 : Colors.transparent,
                ),
                child: Icon(
                  isChecked ? Icons.check : null,
                  color: AppColors.c000000,
                  size: 10.sp,
                ),
              ),
            ),

            UIHelper.horizontalSpace(10.w),
            // Subtitle
            Expanded(
              child: Text(
                widget.subtitle,
                style: TextFontStyle.textStyle15c101820NunitoSansW400,
              ),
            ),
          ],
        ),
        UIHelper.verticalSpace(10.h),
      ],
    );
  }
}
