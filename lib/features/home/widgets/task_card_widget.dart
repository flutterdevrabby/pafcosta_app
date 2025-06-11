import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

import '../../../gen/colors.gen.dart';
import '../../../helpers/navigation_service.dart';
import 'task_tile_list_widget.dart';

class TaskCardWidget extends StatelessWidget {
  const TaskCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 0.5.sw,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
      decoration: ShapeDecoration(
        color: AppColors.cFFFFFF,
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                'Tarefas',
                style: TextFontStyle.textStyle16c101820NunitoW700,
              ),
              InkWell(
                onTap: () {
                  NavigationService.navigateToWithArgs(
                    Routes.navigationBarScreen,
                    {"index": 0},
                  );
                },
                child: Text(
                  'Ver mais',
                  style: TextFontStyle.textStyle13c101820NunitoSansW600
                      .copyWith(decoration: TextDecoration.underline),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          ListView.builder(
            itemCount: 3,
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (_, index) {
              return TaskTileListWidget(
                points: '+5 pontos',
                subtitle: 'Treino básico de segurança',
              );
            },
          ),
        ],
      ),
    );
  }
}
