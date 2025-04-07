import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';

class TabBarWidget extends StatefulWidget {
  final List<String> itemList;
  const TabBarWidget({super.key, required this.itemList});

  @override
  State<TabBarWidget> createState() => _TabBarWidgetState();
}

class _TabBarWidgetState extends State<TabBarWidget> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: widget.itemList.length,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (_, index) {
        String item = widget.itemList[index];
        bool isSelected = selectedIndex == index;
        return GestureDetector(
          onTap: () {
            setState(() {
              selectedIndex = index;
            });
          },
          child: Container(
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.cF1C400 : Colors.transparent,
             borderRadius: BorderRadius.circular(15.r),
            ),

            child: Text(
              item,
              style:
                  isSelected
                      ? TextFontStyle.textStyle16c101820Nunitow700
                      : TextFontStyle.textStyle16c101820Nunitow400,
            ),
          ),
        );
      },
    );
  }
}
