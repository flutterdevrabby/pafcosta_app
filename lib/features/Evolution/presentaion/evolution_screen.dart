import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';
import 'package:pafcosta/common_widgets/custom_cached_network_image.dart';
import 'package:pafcosta/features/task/data/rx_get_task/model/core_task_model.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

import '../../../common_widgets/custom_body_text_widget.dart';
import '../../../common_widgets/custom_button.dart';
import '../../../common_widgets/waiting_widget.dart';
import '../../../constants/app_constants.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/di.dart';
import '../../../helpers/navigation_service.dart';
import '../../../networks/api_acess.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../data/rx_get/model/evolution_model.dart';
import '../widgets/achivement_history_widget.dart';
import '../widgets/cicular_percentage_widget.dart';
import '../widgets/evolution_earn_point_registration_widget.dart';
import '../widgets/evolution_tab_bar_widget.dart';
import '../widgets/reward_requirements_widget.dart';

class EvolutionScreen extends StatefulWidget {
  const EvolutionScreen({super.key});

  @override
  State<EvolutionScreen> createState() => _EvolutionScreenState();
}

class _EvolutionScreenState extends State<EvolutionScreen> {
  @override
  void initState() {
    super.initState();

    evoluationRxObj.evoluationRx(userId: appData.read(kKeyUserId), days: '1d');

    // Task registration
    coreTaskRxObj.coreTask(userId: appData.read(kKeyUserId));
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
      appBar: CustomAppBar(automaticallyImplyLeading: false, title: 'Evolução'),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Body Text
            CustomBodyTextWidget(
              titleText: 'Evolução',
              subTitleText:
                  'Acompanhe o seu progresso e veja o que falta para alcançar o próximo patamar.',
            ),

            // Peroid Selected Widget
            EvoluationTabBarWidget(),

            UIHelper.verticalSpace(20.h),
            StreamBuilder<EvoluationModel>(
              stream: evoluationRxObj.evoluationRxStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return WaitingWidget();
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text('Something Went Wrong.\n Please try again.'),
                  );
                } else if (snapshot.hasData) {
                
                  return Column(
                    children: [
                      CicularPercentageWidget(
                        points:
                            snapshot.data?.data?.pointsData?.pointsAtDate
                                ?.toString() ??
                            '',
                        percent:
                            snapshot
                                .data
                                ?.data
                                ?.pointsData
                                ?.progressPercentage ??
                            0.0,
                      ),

                      UIHelper.verticalSpace(60.h),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomCachedNetworkImage(
                            imageUrl:
                                snapshot.data?.data?.currentLevel?.badge ?? '',
                            height: 80.h,
                            width: 80.w,
                          ),
                          UIHelper.horizontalSpace(10.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                snapshot.data?.data?.currentLevel?.name ?? '',
                                style:
                                    TextFontStyle.textStyle16c101820NunitoW700,
                              ),
                              UIHelper.verticalSpace(5.h),
                              Text(
                                snapshot
                                        .data
                                        ?.data
                                        ?.currentLevel
                                        ?.pointsToNextLevel ??
                                    '',
                                style:
                                    TextFontStyle.textStyle15c101820NunitoW400,
                              ),
                              UIHelper.verticalSpace(5.h),
                              InkWell(
                                onTap: () {
                                  NavigationService.navigateToWithArgs(
                                    Routes.navigationBarScreen,
                                    {"index": 3},
                                  );
                                },
                                child: Text(
                                  'Ver ranking',
                                  style: TextFontStyle
                                      .textStyle15c101820NunitoW400
                                      .copyWith(
                                        decoration: TextDecoration.underline,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),

            UIHelper.verticalSpace(10.h),
            Text(
              'Atingir o próximo patamar',
              style: TextFontStyle.textStyle24c101820NunitoW700,
            ),
            UIHelper.verticalSpace(5.h),
            Text(
              'Complete estas tarefas e acumule mais pontos para subir de patamar.',
              style: TextFontStyle.textStyle15c101820NunitoSansW400,
            ),
            UIHelper.verticalSpace(20.h),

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
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: EvoluationEarnPointRegistrationWidget(
                          points:
                              '${snapshot.data?.data![index].points} pontos',
                          subtitle: '${snapshot.data?.data![index].title}',
                        ),
                      );
                    },
                  );
                } else {
                  return Text('No data Availbe');
                }
              },
            ),

            UIHelper.verticalSpace(10.h),

            CustomButton(
              buttonName: 'Ver todas as tarefas',
              onPressed: () {
                toogleTask();
              },
              borderRadius: 15.r,
              side: BorderSide.none,
              color: AppColors.cF1C400,
              textStyle: TextFontStyle.textStyle16c101820NunitoW800,
            ),

            UIHelper.verticalSpace(30.h),
            Text(
              'Requisitos para o prémio financeiro',
              style: TextFontStyle.textStyle24c101820NunitoW700,
            ),
            UIHelper.verticalSpace(5.h),
            Text(
              'Conheça os requisitos para ser elegível para o prémio financeiro no final do ano.',
              style: TextFontStyle.textStyle15c101820NunitoSansW400,
            ),
            UIHelper.verticalSpace(20.h),

            // Reward Requirements Widget
            StreamBuilder<EvoluationModel>(
              stream: evoluationRxObj.evoluationRxStream,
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
                    itemCount: snapshot.data?.data?.rewardRequirements?.length,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      var data =
                          snapshot.data?.data?.rewardRequirements?[index];
                      return RewardRequirementsWidget(
                        title: data?.title ?? '',
                        description: data?.description ?? '',
                      );
                    },
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),

            UIHelper.verticalSpace(20.h),
            Text(
              'Histórico de Conquistas',
              style: TextFontStyle.textStyle24c101820NunitoW700,
            ),
            UIHelper.verticalSpace(5.h),
            Text(
              'Consulte o histórico das suas conquistas e veja quando atingiu cada patamar.',
              style: TextFontStyle.textStyle15c101820NunitoSansW400,
            ),
            UIHelper.verticalSpace(20.h),

            //  Achivement History Widget
             StreamBuilder<EvoluationModel>(
              stream: evoluationRxObj.evoluationRxStream,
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
                    itemCount: snapshot.data?.data?.achievementsHistory?.length,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      var data =
                          snapshot.data?.data?.achievementsHistory?[index];
                      return   AchivementHistoryWidget(title: data?.title ?? '', date:data?.date ?? '', imageUrl: data?.imageUrl ?? '');
                    },
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
            

            UIHelper.verticalSpace(110.h),
          ],
        ),
      ),
    );
  }
}
