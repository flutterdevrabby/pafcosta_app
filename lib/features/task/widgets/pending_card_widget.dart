import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/constants/text_font_style.dart';

import '../../../gen/colors.gen.dart';

class PendingCardWidget extends StatelessWidget {
  const PendingCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Container(
          decoration: ShapeDecoration(
            // color: AppColors.cF6F6F6,
            color: Colors.grey,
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
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.r),
                  color: AppColors.cFFA500,
                ),
                child: Text(
                  'Pendente',
                  style: TextFontStyle.textStyle10cffffffNunitoSansW600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
