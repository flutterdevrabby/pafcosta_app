import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';

class ChartItemWidget extends StatelessWidget {
  final int index;
  final String minPoints;
  final String levelName;

  const ChartItemWidget({
    super.key,
    required this.index,
    required this.minPoints,
    required this.levelName,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 18.w,
          height: 18.h,
          decoration: ShapeDecoration(
            color:
                index == 0
                    ? AppColors.cFFFFFF
                    : index == 1
                    ? AppColors.c934830
                    : index == 2
                    ? AppColors.cB4B6B4
                    : AppColors.cBD9B16,
            shape: OvalBorder(
              side: BorderSide(width: 0.50.w, color: AppColors.c101820),
            ),
          ),
        ),

        UIHelper.horizontalSpace(10.w),

        Expanded(
          child: Text(
            index == 0
                ? levelName
                : index == 1
                ? 'Patamar $levelName, alcançar pelo menos $minPoints pontos'
                : index == 2
                ? 'Patamar $levelName, alcançar pelo menos $minPoints pontos'
                : 'Patamar $levelName, alcançar pelo menos $minPoints pontos',

            style: TextFontStyle.textStyle13c101820NunitoSansw400,
          ),
        ),
      ],
    );
  }
}
