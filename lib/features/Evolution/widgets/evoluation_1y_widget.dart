import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/features/Evolution/widgets/cicular_percentage_widget.dart';
import 'package:pafcosta/gen/colors.gen.dart';

import '../../../common_widgets/custom_button.dart';
import '../../../common_widgets/custom_cached_network_image.dart';
import '../../../constants/text_font_style.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';
import '../../task/widgets/earn_point_registration_widget.dart';
import '../data/rx_get/model/evolution_model_1y.dart';
import 'achivement_history_widget.dart';
import 'reward_requirements_widget.dart';

// Section 6: 6. User Points and Levels =>
// Methos Get: Get User Points Evolution
class Evoluation1yWidget extends StatefulWidget {
  final EvoluationModel1Y evoluationModel1Y;
  const Evoluation1yWidget({super.key, required this.evoluationModel1Y});

  @override
  State<Evoluation1yWidget> createState() => _Evoluation1yWidgetState();
}

class _Evoluation1yWidgetState extends State<Evoluation1yWidget> {
  bool isTask = false;

  void _toogleTaskExpand() {
    setState(() {
      isTask = !isTask;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(vertical: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //CicularPercentageWidget
          CicularPercentageWidget(
            points:
                widget.evoluationModel1Y.data?.pointsData?.pointsAtDate ?? '',
            percent:
                widget.evoluationModel1Y.data?.pointsData?.progressPercentage ??
                0.0,
          ),
          UIHelper.verticalSpace(20.h),

          // Level Card
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomCachedNetworkImage(
                imageUrl:
                    widget.evoluationModel1Y.data?.currentLevel?.badge ?? '',
                height: 80.h,
                width: 80.w,
              ),
              UIHelper.horizontalSpace(10.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.evoluationModel1Y.data?.currentLevel?.name ?? '',

                    style: TextFontStyle.textStyle16c101820NunitoW700,
                  ),
                  UIHelper.verticalSpace(5.h),
                  Text(
                    widget
                            .evoluationModel1Y
                            .data
                            ?.currentLevel
                            ?.pointsToNextLevel ??
                        '',
                    style: TextFontStyle.textStyle15c101820NunitoW400,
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
                      style: TextFontStyle.textStyle15c101820NunitoW400
                          .copyWith(decoration: TextDecoration.underline),
                    ),
                  ),
                ],
              ),
            ],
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

          // Register Task
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount:
                isTask
                    ? widget.evoluationModel1Y.data?.availableTasks?.length
                    : (widget.evoluationModel1Y.data?.availableTasks?.length)
                        ?.clamp(0, 3),
            itemBuilder: (_, index) {
              var data = widget.evoluationModel1Y.data?.availableTasks?[index];
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: EarnPointRegistrationWidget(
                  points: '${data?.points?.toInt()} pontos',
                  title: data?.title ?? '',
                  id: data!.id!,
                ),
              );
            },
          ),

          UIHelper.verticalSpace(10.h),

          CustomButton(
            buttonName: 'Ver todas as tarefas',
            onPressed: () {
              _toogleTaskExpand();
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

          //  rewardRequirements
          ListView.builder(
            shrinkWrap: true,
            itemCount:
                widget.evoluationModel1Y.data?.rewardRequirements?.length,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              var data =
                  widget.evoluationModel1Y.data?.rewardRequirements?[index];

              return RewardRequirementsWidget(
                title: data?.title ?? '',
                description: data?.description ?? '',
              );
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

          // Achivement History Widget
          ListView.builder(
            shrinkWrap: true,
            itemCount:
                widget.evoluationModel1Y.data?.achievementsHistory?.length,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              var data =
                  widget.evoluationModel1Y.data?.achievementsHistory?[index];
              return AchivementHistoryWidget(
                title: data?.title ?? '',
                date: data?.date ?? '',
                imageUrl: data?.imageUrl ?? '',
              );
            },
          ),
        ],
      ),
    );
  }
}
