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
import '../data/models/task_history_model.dart';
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
            
            StreamBuilder<TaskHistoryModel>(
              stream: historyTaskRxObj.historyTaskRxStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return WaitingWidget();
                } else if (snapshot.hasError) {
                  return Center(child: Text('Something went Wrong'));
                } else if (snapshot.hasData) {
                  TaskHistoryModel? taskHistoryModel = snapshot.data;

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
                              data?.status == 'approved'
                                  ? AppColors.c28A745
                                  : data?.status == 'pending'
                                  ? AppColors.cFFA500
                                  : data?.status == 'rejected'
                                  ? AppColors.cDC3545
                                  : Colors.grey,
                          taskStatus:
                              data?.status == 'approved'
                                  ? 'approved'
                                  : data?.status == 'pending'
                                  ? 'pending'
                                  : data?.status == 'rejected'
                                  ? 'rejected'
                                  : 'none',
                          time: DateFormat("HH:mm").format(
                            DateFormat(
                              "dd/MM/yyyy HH:mm:ss",
                            ).parse(data?.datetimeSubmission ?? ''),
                          ),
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
