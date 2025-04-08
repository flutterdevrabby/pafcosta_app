import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../provider/period_selection_provider.dart';

class PeriodSelectionWidget extends StatelessWidget {
  const PeriodSelectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PeriodSelectionProvider>(
      builder: (context, provider, child) {
        return Container(
          width: 1.sw,
          height: 50.h,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15.r),
          ),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: provider.itemList.length,
            itemBuilder: (context, index) {
              final isSelected = provider.selectedIndex == index;

              return GestureDetector(
                onTap: () {
                  provider.updateSelectedIndex(index);
                },
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 5.w),
                  padding: EdgeInsets.symmetric(
                   horizontal: 20.w,
                    vertical: 15.h,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.cF1C400 : Colors.transparent,
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  child: Center(
                    child: Text(
                      provider.itemList[index],
                      style:
                          isSelected
                              ? TextFontStyle.textStyle16c101820NunitoW700
                              : TextFontStyle.textStyle16c101820NunitoW400,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
