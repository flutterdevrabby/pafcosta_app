import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';

class ChartItemWidget extends StatelessWidget {
  final Color color;
  final String label;
  final double? borderWidth;

  const ChartItemWidget({
    super.key,
    required this.color,
    required this.label,
    this.borderWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 18.w,
          height: 18.h,
          decoration: ShapeDecoration(
            color: color,
            shape: OvalBorder(
              side: BorderSide(
                width: borderWidth ?? 0.50.w,
                color: AppColors.c101820,
              ),
            ),
          ),
        ),

        UIHelper.horizontalSpace(10.w),

        Expanded(
          child: Text(
            label,
            style: TextFontStyle.textStyle13c101820NunitoSansw400,
          ),
        ),
      ],
    );
  }
}
 