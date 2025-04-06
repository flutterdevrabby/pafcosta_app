import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../gen/colors.gen.dart';

class PendingTaskWidget extends StatelessWidget {
  const PendingTaskWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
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
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Tarefas Pendentes'),

              IconButton(onPressed: () {}, icon: Icon(Icons.arrow_circle_down)),
            ],
          ),

          Container(
            decoration: ShapeDecoration(
              color: const Color(0xFFF6F6F6) /* Background-Color */,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              shadows: [
                BoxShadow(
                  color: Color(0x0C000000),
                  blurRadius: 13,
                  offset: Offset(-3, 7),
                  spreadRadius: 0,
                ),
              ],
            ),

            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  color: AppColors.cFFA500,
                  child: Align(
                    alignment: Alignment.center,
                    child: Text('Pendente'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
