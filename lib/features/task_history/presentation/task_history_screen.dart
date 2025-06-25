import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';
import 'package:pafcosta/common_widgets/waiting_widget.dart';
import 'package:pafcosta/constants/app_constants.dart';
import 'package:pafcosta/helpers/di.dart';

import '../../../common_widgets/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_acess.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../../task/data/rx_get_task_filter/model/task_filtering_model.dart';
import '../widgets/task_history_tile_widget.dart';

class TaskHistoryScreen extends StatefulWidget {
  const TaskHistoryScreen({super.key});

  @override
  State<TaskHistoryScreen> createState() => _TaskHistoryScreenState();
}

class _TaskHistoryScreenState extends State<TaskHistoryScreen> {
  @override
  void initState() {
    super.initState();

    historyTaskRxObj.historyTaskRx(userId: appData.read(kKeyUserId));
  }

  bool isTask = false;

  void toogleTaskUpdated() {
    setState(() {
      isTask = !isTask;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        title: 'Histórico de tarefas',
        leading: BackButton(
          color: AppColors.c000000,
          onPressed: () {
            NavigationService.navigateToWithArgs(Routes.navigationBarScreen, {
              "index": 0,
            });
          },
        ),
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
            
            StreamBuilder<TaskFilteringModel>(
                stream: taskFilteringRxObj.taskFilteringRxStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return WaitingWidget();
                } else if (snapshot.hasError) {
                  return Center(child: Text('Something went Wrong'));
                } else if (snapshot.hasData) {
                  TaskFilteringModel? taskHistoryModel = snapshot.data;

                  return ListView.builder(
                    itemCount:
                        isTask
                            ? taskHistoryModel?.data?.tasks?.length
                            : (taskHistoryModel?.data?.tasks?.length ?? 0).clamp(
                              0,
                              10,
                            ),
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (_, index) {
                      var data = taskHistoryModel?.data?.tasks?[index];

                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: TaskHistoryTileWidget(
                          backgroundColor:
                              data?.statusCode == 'approved'
                                  ? AppColors.c28A745
                                  : data?.statusCode == 'pending'
                                  ? AppColors.cFFA500
                                  : data?.statusCode == 'rejected'
                                  ? AppColors.cDC3545
                                  : Colors.grey,
                          taskStatus:
                              data?.statusCode == 'approved'
                                  ? data?.statusLabel ?? ''
                                  : data?.statusCode == 'pending'
                                  ? data?.statusLabel ?? ''
                                  : data?.statusCode == 'rejected'
                                  ? data?.statusLabel ?? ''
                                  : 'none',
                          time: data?.datetimeSubmission != null
                              ? DateFormat('HH:mm').format(data!.datetimeSubmission!)
                              : '',
                          
                       
                          points: data?.taskPoints ?? '',
                          title: data?.parentTask?.title ?? "",
                          subtitle: data?.description ?? '',
                        ),
                      );
                    },
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),

            /*  UIHelper.verticalSpace(20.h),
            Text(
              'Ontem - quinta-feira, 13 de fevereiro de 2025',
              style: TextFontStyle.textStyle15c101820NunitoW700,
            ), */
            UIHelper.verticalSpace(20.h),

            CustomButton(
              color: AppColors.cF1C400,
              borderRadius: 15.r,
              side: BorderSide.none,
              textStyle: TextFontStyle.textStyle16c101820NunitoW800,
              height: 0.h,
              padding: EdgeInsets.symmetric(vertical: 18.h),
              buttonName: 'Ver todo o histórico',
              onPressed: () {
                toogleTaskUpdated();
              },
            ),

            UIHelper.verticalSpaceMediumLarge,
          ],
        ),
      ),
    );
  }
}
