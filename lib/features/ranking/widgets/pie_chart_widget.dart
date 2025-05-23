import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/colors.gen.dart';

import '../model/pie_chart_model.dart';

class PieChartWidget extends StatefulWidget {

  final List<PieChartModel> pieChartList;
 const PieChartWidget({super.key, required this.pieChartList});

  @override
  State<PieChartWidget> createState() => _PieChartWidgetState();
}

class _PieChartWidgetState extends State<PieChartWidget> {

  /*  final List<PieChartModel>  pieChartList = [
      PieChartModel(color: AppColors.cFFFFFF, title: '81'),
      PieChartModel(color: AppColors.c934830, title: '20'),
      PieChartModel(color: AppColors.cB4B6B4, title: '47'),
      PieChartModel(color: AppColors.cBD9B16, title: '2'),
      //  MyData(value: 50, color: Colors.amber, title: ''),
    ]; */
  int _touchedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300.h,
      margin: EdgeInsets.all(20.sp),
      child: PieChart(
        curve: Curves.bounceOut,
        // ignore: deprecated_member_use
        swapAnimationDuration: Duration(milliseconds: 300),
        PieChartData(
          centerSpaceRadius: 80.r,
          centerSpaceColor: AppColors.cF6F6F6,
          sectionsSpace: 10,
          startDegreeOffset: 90,
          pieTouchData: PieTouchData(
            mouseCursorResolver: (FlTouchEvent e, PieTouchResponse? r) {
              return SystemMouseCursors.click;
            },
            touchCallback: (FlTouchEvent e, PieTouchResponse? r) {
              if (r != null && r.touchedSection != null) {
                setState(() {
                  _touchedIndex = r.touchedSection!.touchedSectionIndex;
                });
              }
            },
           
          ),
    
          sections:
          widget.    pieChartList.asMap().entries.map((mapEntry) {
                final index = mapEntry.key;
                final data = mapEntry.value;
                //     final isTouched = _touchedIndex == index;
                //      final isLast = isTouched;
    
                return PieChartSectionData(
                  // value: data.value,
                  color: data.color,
                  radius: _touchedIndex == index ? 80.r : 50.r,
                  showTitle: true,
                  titleStyle:
                  // isLast
                  // ?
                  TextFontStyle.textStyle10cFFFFFFNunitow700.copyWith(
                    fontSize: 15.sp,
                    color: AppColors.c000000,
                  ),
                  //: TextFontStyle.textStyle10cFFFFFFNunitow700,
                  title: data.title,
                  /*  title:
                      isTouched
                          ? '${data.title}\n${data.value.toInt()}'
                          : data.title, */
    
                  /*  borderSide:
                      isLast
                          ? BorderSide(width: 4, color: Colors.black)
                          : null, */
                );
              }).toList(),
        ),
      ),
    );
  }
}


