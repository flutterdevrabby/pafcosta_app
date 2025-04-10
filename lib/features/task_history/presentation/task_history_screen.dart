import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';
import 'package:pafcosta/helpers/navigation_service.dart';

import '../../../common_widgets/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../../task/widgets/notification_badges.dart';
import '../widgets/task_history_tile_widget.dart';

class TaskHistoryScreen extends StatefulWidget {
  const TaskHistoryScreen({super.key});

  @override
  State<TaskHistoryScreen> createState() => _TaskHistoryScreenState();
}

class _TaskHistoryScreenState extends State<TaskHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        automaticallyImplyLeading: false,
        height: 60.h,
        backgroundColor: AppColors.cF1C400,
        title: 'Histórico de tarefas',
        style: TextFontStyle.textStyle18c000000NunitoSansW700.copyWith(
          fontFamily: 'Nunito',
        ),
        leading: BackButton(color: AppColors.c000000, onPressed: () {
          NavigationService.goBack;
        }),
        actions: [
          NotificationBadge(notificationCount: 3, onTap: () {}),
          UIHelper.horizontalSpace(5.w),
          Builder(
            builder:
                (context) => IconButton(
                  icon: SvgPicture.asset(
                    Assets.icons.menuBar,
                    width: 25.w,
                    height: 25.h,
                    fit: BoxFit.none,
                    colorFilter: ColorFilter.mode(
                      AppColors.c000000,
                      BlendMode.srcIn,
                    ),
                  ),
                  onPressed: () {
                    Scaffold.of(context).openEndDrawer();
                  },
                ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(10.h),
            Text(
              'Histórico de Tarefas',
              style: TextFontStyle.textStyle24c101820NunitoW700,
            ),
            UIHelper.verticalSpace(5.h),
            Text(
              'Consulte todas as tarefas registadas e os pontos acumulados.',
              style: TextFontStyle.textStyle15c101820NunitoSansW400,
            ),
            UIHelper.verticalSpace(20.h),
            Text(
              'Hoje - sexta-feira, 14 de fevereiro de 2025',
              style: TextFontStyle.textStyle15c101820NunitoW700,
            ),
            UIHelper.verticalSpace(20.h),

            //todays List of Task Items
            ListView.builder(
              itemCount: 1,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (_, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  child: TaskHistoryTileWidget(
                    backgroundColor: AppColors.c28A745,
                    isTask: 'Aprovado',
                    time: '08:30',
                    points: '0.1 pontos ganhos',
                    title: 'Registo de picagens',
                    subtitle: 'Entrada ao trabalho.',
                  ),
                );
              },
            ),
            UIHelper.verticalSpace(20.h),
            Text(
              'Ontem - quinta-feira, 13 de fevereiro de 2025',
              style: TextFontStyle.textStyle15c101820NunitoW700,
            ),
            UIHelper.verticalSpace(20.h),
             //Yeasterday List of Task Items
            ListView.builder(
              itemCount: 10,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (_, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  child: TaskHistoryTileWidget(
                    backgroundColor: AppColors.cFFA500,
                    isTask: 'Pendente',
                    time: '08:30',
                    points: '0.1 pontos ganhos',
                    title: 'Registo de picagens',
                    subtitle: 'Entrada ao trabalho.',
                  ),
                );
              },
            ),


            CustomButton(
              color: AppColors.cF1C400,
              borderRadius: 15.r,
              side: BorderSide.none,
              textStyle: TextFontStyle.textStyle16c101820NunitoW800,
              height: 0.h,
              padding: EdgeInsets.symmetric(vertical: 18.h),
              buttonName: 'Ver todo o histórico', onPressed: (){}),
          ],
        ),
      ),
    );
  }
}
