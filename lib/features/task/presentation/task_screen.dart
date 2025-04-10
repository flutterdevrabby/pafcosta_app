import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/features/home/widgets/custom_drawer_widget.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import '../../../common_widgets/custom_button.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../widgets/earn_point_registration_widget.dart';
import '../widgets/pending_task_widget.dart';
import '../widgets/task_outer_widget.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  final int currentStep = 3;
  final int totalSteps = 6;

  bool isPendingTask = false;

  void tooglePendingTask() {
    setState(() {
      isPendingTask = !isPendingTask;
    });
  }

  bool isApproveTask = false;

  void toogleApproveTask() {
    setState(() {
      isApproveTask = !isApproveTask;
    });
  }

  bool isNoApproveTask = false;

  void toogleNoApproveTask() {
    setState(() {
      isNoApproveTask = !isNoApproveTask;
    });
  }

  @override
  Widget build(BuildContext context) {
    double progress = currentStep / totalSteps;
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(title: 'Tarefas'),

      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(10.h),
            Text(
              'Tarefas a realizar',
              style: TextFontStyle.textStyle24c101820NunitoW700,
            ),
            UIHelper.verticalSpace(5.h),
            Text(
              'Registe tarefas para ganhar pontos.',
              style: TextFontStyle.textStyle15c101820NunitoSansW400,
            ),
            UIHelper.verticalSpace(20.h),

            //
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 2,
              itemBuilder: (_, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  child: EarnPointRegistrationWidget(
                    points: '+5 pontos',
                    subtitle: 'Treino básico de segurança',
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
                decoration: TextDecoration.underline,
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
            UIHelper.verticalSpace(20.h),
            // Progress Bar
            LinearProgressIndicator(
              value: progress,
              borderRadius: BorderRadius.circular(50.r),
              backgroundColor: AppColors.cFFFFFF,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.yellow.shade700),
              minHeight: 15.h,
            ),
            UIHelper.verticalSpace(20.h),

            // Pending task Card
            TaskOuterWidget(
              title: 'Tarefas Pendentes',
              onTap: () {
                tooglePendingTask();
              },
              isShow: isPendingTask,
              child: ListView.builder(
                itemCount: isPendingTask ? 10 : 0,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (_, index) {
                  return PendingTaskWidget(
                    color: AppColors.cFFA500,
                    isStatus: 'Pendente',
                    title: 'Reportar quase acidentes',
                    points: '5 pontos pendentes',
                    subtitle: 'Quase acidente na obra de Viseu.',
                    date: '13 de fevereiro 2025',
                  );
                },
              ),
            ),

            UIHelper.verticalSpace(20.h),
            // Approved Tasks Card
            TaskOuterWidget(
              title: 'Tarefas Aprovadas',
              onTap: () {
                toogleApproveTask();
              },
              isShow: isApproveTask,
              child: ListView.builder(
                itemCount: isApproveTask ? 10 : 0,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (_, index) {
                  return PendingTaskWidget(
                    color: AppColors.c28A745,
                    isStatus: 'Pendente',
                    title: 'Reportar quase acidentes',
                    points: '5 pontos pendentes',
                    subtitle: 'Quase acidente na obra de Viseu.',
                    date: '13 de fevereiro 2025',
                  );
                },
              ),
            ),

            UIHelper.verticalSpace(20.h),
            // Unapproved Tasks Card
            TaskOuterWidget(
              title: 'Tarefas Não Aprovadas',
              onTap: () {
                toogleNoApproveTask();
              },
              isShow: isNoApproveTask,
              child: ListView.builder(
                itemCount: isNoApproveTask ? 10 : 0,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (_, index) {
                  return PendingTaskWidget(
                    color: AppColors.cDC3545,

                    isStatus: 'Pendente',
                    title: 'Reportar quase acidentes',
                    points: '5 pontos pendentes',
                    subtitle: 'Quase acidente na obra de Viseu.',
                    date: '13 de fevereiro 2025',
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
