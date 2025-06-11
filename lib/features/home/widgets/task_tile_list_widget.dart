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
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 10.h),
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
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
            child: Text(
              widget.points,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: TextFontStyle.textStyle13c101820NunitoSansW400,
            ),
          ),


          UIHelper.verticalSpace(10.h),

          Text(
            widget.subtitle,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: TextFontStyle.textStyle15c101820NunitoSansW400,
          ),

          UIHelper.verticalSpace(10.h),
        ],
      ),
    );
  }
}
