import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';
import 'package:pafcosta/constants/app_constants.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/features/home/widgets/custom_drawer_widget.dart';
import 'package:pafcosta/features/task/data/rx_get_task/model/core_task_model.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import 'package:pafcosta/networks/api_acess.dart';

import '../../../common_widgets/custom_body_text_widget.dart';
import '../../../common_widgets/custom_button.dart';
import '../../../common_widgets/custom_expandsion_tile_widget.dart';
import '../../../common_widgets/waiting_widget.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/di.dart';
import '../data/rx_get_task_filter/model/task_filtering_model.dart';
import '../widgets/earn_point_registration_widget.dart';
import '../widgets/pending_task_widget.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  String? overallCount;
  double? overallPercentage;

  @override
  void initState() {
    super.initState();

    // ALl Task will show from this apis
    coreTaskRxObj.coreTask(userId: appData.read(kKeyUserId));

    // 3 Types Task Filtering like Pending , Approved and No Approve
    // User id Must be need other wise it is not working
    taskFilteringRxObj.taskFilteringRx(userId: appData.read(kKeyUserId)).then((
      response,
    ) {
      setState(() {
        overallCount = response.data?.overallCount ?? '';
        overallPercentage = response.data?.overallPercentage ?? 0.0;
      });
    });
  }

  bool isTask = false;

  void toogleTask() {
    setState(() {
      isTask = !isTask;
    });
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

            StreamBuilder<CoreTaskModel>(
              stream: coreTaskRxObj.coreTaskRxStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return WaitingWidget();
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text('Something Went Wrong.\n Please try again.'),
                  );
                } else if (snapshot.hasData) {
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount:
                        isTask
                            ? snapshot.data?.data?.length ?? 0
                            : (snapshot.data?.data?.length ?? 0).clamp(0, 5),
                    itemBuilder: (_, index) {
                      var data = snapshot.data?.data?[index];
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: EarnPointRegistrationWidget(
                          points:
                              '${data?.points?.toStringAsFixed(1).toString()} pontos',
                          title: data?.title ?? '',
                          id: data!.id!,
                        ),
                      );
                    },
                  );
                } else {
                  return Center(child: Text('Task Not Available'));
                }
              },
            ),

            UIHelper.verticalSpace(20.h),

            CustomButton(
              buttonName: 'Ver todas as tarefas',
              onPressed: () {
                toogleTask();
              },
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
                overallCount ?? '',
                // '3 tarefas aprovadas de 6',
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
                  width: 1.sw * (overallPercentage ?? 0.0),
                  height: 14.h,
                  decoration: ShapeDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.cF1C400.withValues(alpha: 0.40),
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

            StreamBuilder<TaskFilteringModel>(
              stream: taskFilteringRxObj.taskFilteringRxStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return WaitingWidget();
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text('Something Went Wrong.\n Please try again.'),
                  );
                } else if (snapshot.hasData) {
                  // final tasks = snapshot.data!.overallData!.data; //snapshot.data!.data!;

                  final tasks = snapshot.data!.data!.tasks!;

                  // Group tasks by status
                  final pendingTasks =
                      tasks
                          .where((task) => task.statusCode == 'pending')
                          .toList();
                  final approvedTasks =
                      tasks
                          .where((task) => task.statusCode == 'approved')
                          .toList();
                  final rejectedTasks =
                      tasks
                          .where((task) => task.statusCode == 'rejected')
                          .toList();

                  //     final pend =

                  return Column(
                    spacing: 10.h,
                    children: [
                      // Pending Tasks
                      if (pendingTasks.isNotEmpty)
                        CustomExpandsionTileWidget(
                          title: 'Tarefas Pendentes',
                          children:
                              pendingTasks.map((data) {
                                return PendingTaskWidget(
                                  color: AppColors.cFFA500,
                                  isStatus: data.statusLabel ?? '',
                                  title: data.parentTask?.title ?? '',
                                  points: data.taskPoints ?? '',
                                  subtitle: data.description ?? '',
                                  date:
                                      data.datetimeSubmission != null
                                          ? DateFormat(
                                            'HH:mm',
                                          ).format(data.datetimeSubmission!)
                                          : '',
                                );
                              }).toList(),
                        ),

                      // Approved Tasks
                      if (approvedTasks.isNotEmpty)
                        CustomExpandsionTileWidget(
                          title: 'Tarefas Aprovadas',
                          children:
                              approvedTasks.map((data) {
                                return PendingTaskWidget(
                                  color: AppColors.c28A745,
                                  isStatus: data.statusLabel ?? '',
                                  title: data.parentTask?.title ?? '',
                                  points: data.taskPoints ?? '',
                                  subtitle: data.description ?? '',
                                 date:
                                      data.datetimeSubmission != null
                                          ? DateFormat(
                                            'dd/MM/yyyy HH:mm:ss',
                                          ).format(data.datetimeSubmission!)
                                          : '',
                                );
                              }).toList(),
                        ),

                      // Rejected Tasks
                      if (rejectedTasks.isNotEmpty)
                        CustomExpandsionTileWidget(
                          title: 'Tarefas Não Aprovadas',
                          children:
                              rejectedTasks.map((data) {
                                return PendingTaskWidget(
                                  color: AppColors.cDC3545,
                                  isStatus: data.statusLabel ?? '',
                                  title: data.parentTask?.title ?? '',
                                  points: data.taskPoints ?? '',
                                  subtitle: data.description ?? '',
                                 date:
                                      data.datetimeSubmission != null
                                          ? DateFormat(
                                            'dd/MM/yyyy HH:mm:ss',
                                          ).format(data.datetimeSubmission!)
                                          : '',
                                );
                              }).toList(),
                        ),
                    ],
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),

            UIHelper.verticalSpace(20.h),

            // Unapproved task
            /* CustomExpandsionTileWidget(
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
            ), */
            UIHelper.verticalSpaceExtraLarge,
          ],
        ),
      ),
    );
  }
}
