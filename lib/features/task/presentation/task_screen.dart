import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';
import 'package:pafcosta/common_widgets/loading_indicators.dart';
import 'package:pafcosta/constants/app_constants.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/features/home/widgets/custom_drawer_widget.dart';
import 'package:pafcosta/features/task/data/rx_get/model/core_task_model.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import 'package:pafcosta/networks/api_acess.dart';

import '../../../common_widgets/custom_body_text_widget.dart';
import '../../../common_widgets/custom_button.dart';
import '../../../common_widgets/custom_expandsion_tile_widget.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/di.dart';
import '../widgets/earn_point_registration_widget.dart';
import '../widgets/pending_task_widget.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  double progress = 0.4; // From 0.0 to 1.0 (60% progress)

  @override
  void initState() {
    super.initState();
    coreTaskRxObj.coreTask(userId: appData.read(kKeyUserId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(title: 'Tarefas'),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Body Text
            CustomBodyTextWidget(
              titleText: 'Tarefas a realizar',
              subTitleText: 'Registe tarefas para ganhar pontos.',
            ),

            //
            StreamBuilder<CoreTaskModel>(
              stream: coreTaskRxObj.coreTaskRxStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return loadingIndicatorCircle();
                }
                if (snapshot.hasData) {
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: snapshot.data?.data?.length,
                    itemBuilder: (_, index) {
                      var data = snapshot.data?.data?[index];
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: EarnPointRegistrationWidget(
                          points: '${data!.points?.toInt()} pontos',
                          subtitle: data.title ?? '',
                          /*   onPressed: () {
                          if (index == 0) {
                            print('Task 1');
                          } else if (index == 5) {
                            print('Task 5');
                          }
                        }, */
                        ),
                      );
                    },
                  );
                } else {
                  return Text('no data availavle');
                }
              },
            ),

            UIHelper.verticalSpace(20.h),

            CustomButton(
              buttonName: 'Ver todas as tarefas',
              onPressed: () {},
              textStyle: TextFontStyle.textStyle16c101820NunitoW800,
              color: AppColors.cF1C400,
              borderRadius: 15.r,
              side: BorderSide.none,
              width: 1.sw,
            ),

            UIHelper.verticalSpace(30.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Estado das tarefas',
                  style: TextFontStyle.textStyle24c101820NunitoW700,
                ),
                InkWell(
                  onTap: () {
                    NavigationService.navigateTo(Routes.taskHistoryScreen);
                  },
                  child: Text(
                    'Ver histórico',
                    style: TextFontStyle.textStyle13c101820NunitoSansW600
                        .copyWith(decoration: TextDecoration.underline),
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(5.h),
            Text(
              'Tarefas da última semana.',
              style: TextFontStyle.textStyle13c101820NunitoSansW600.copyWith(
                fontSize: 15.sp,
              ),
            ),

            UIHelper.verticalSpace(20.h),
            Align(
              alignment: Alignment.center,
              child: Text(
                '3 tarefas aprovadas de 6',
                style: TextFontStyle.textStyle13c101820NunitoSansW600.copyWith(
                  decoration: TextDecoration.underline,
                  fontSize: 15.sp,
                ),
              ),
            ),
            UIHelper.verticalSpace(10.h),

            // Progress Bar
            Stack(
              children: [
                // Background Bar
                Container(
                  width: 1.sw,
                  height: 14.h,
                  decoration: ShapeDecoration(
                    color: AppColors.cFFFFFF,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                  ),
                ),

                // Progress Bar
                Container(
                  width: 1.sw * progress,
                  height: 14.h,
                  decoration: ShapeDecoration(
                    gradient: LinearGradient(
                      colors: [
                        // ignore: deprecated_member_use
                        AppColors.cF1C400.withOpacity(0.40),
                        AppColors.cF1C400,
                      ],
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                  ),
                ),
              ],
            ),

            UIHelper.verticalSpace(20.h),

            // Pending task
            CustomExpandsionTileWidget(
              title: 'Tarefas Pendentes',
              children: [
                PendingTaskWidget(
                  color: AppColors.cFFA500,
                  isStatus: 'Pendente',
                  title: 'Reportar quase acidentes',
                  points: '5 pontos pendentes',
                  subtitle: 'Quase acidente na obra de Viseu.',
                  date: '13 de fevereiro 2025',
                ),
              ],
            ),

            UIHelper.verticalSpace(20.h),

            // Approved task
            CustomExpandsionTileWidget(
              title: 'Tarefas Aprovadas',
              children: [
                PendingTaskWidget(
                  color: AppColors.c28A745,
                  isStatus: 'Pendente',
                  title: 'Reportar quase acidentes',
                  points: '5 pontos pendentes',
                  subtitle: 'Quase acidente na obra de Viseu.',
                  date: '13 de fevereiro 2025',
                ),
              ],
            ),

            UIHelper.verticalSpace(20.h),

            // Unapproved task
            CustomExpandsionTileWidget(
              title: 'Tarefas Não Aprovadas',
              children: [
                PendingTaskWidget(
                  color: AppColors.cDC3545,
                  isStatus: 'Pendente',
                  title: 'Reportar quase acidentes',
                  points: '5 pontos pendentes',
                  subtitle: 'Quase acidente na obra de Viseu.',
                  date: '13 de fevereiro 2025',
                ),
              ],
            ),

            UIHelper.verticalSpace(200.h),
          ],
        ),
      ),
    );
  }
}
