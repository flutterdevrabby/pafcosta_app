import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';
import 'package:pafcosta/common_widgets/loading_indicators.dart';
import 'package:pafcosta/features/task/data/rx_get/model/core_task_model.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

import '../../../common_widgets/custom_body_text_widget.dart';
import '../../../common_widgets/custom_button.dart';
import '../../../constants/app_constants.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/di.dart';
import '../../../helpers/navigation_service.dart';
import '../../../networks/api_acess.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../data/rx_get/model/evolution_model.dart';
import '../widgets/cicular_percentage_widget.dart';
import '../widgets/evolution_earn_point_registration_widget.dart';
import '../widgets/evolution_tab_bar_widget.dart';

class EvolutionScreen extends StatefulWidget {
  const EvolutionScreen({super.key});

  @override
  State<EvolutionScreen> createState() => _EvolutionScreenState();
}

class _EvolutionScreenState extends State<EvolutionScreen> {
  @override
  void initState() {
    super.initState();
    evoluationRxObj.evoluationRx(userId: appData.read(kKeyUserId));
    coreTaskRxObj.coreTask(userId: appData.read(kKeyUserId));
  }

  String? currentLevel;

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

            /*   Row(
              children: [
                CircleAvatar(
                  maxRadius: 12.r,
                  backgroundColor: Color(0xFFF1C400),
                  child: SvgPicture.asset(
                    Assets.icons.arrowLeft,
                    width: 16.w,
                    fit: BoxFit.none,
                    height: 16.h,
                  ),
                ),

                Expanded(
                  child: Text(
                    currentLevel ?? '',
                    //  'Hoje',
                    textAlign: TextAlign.center,
                    style: TextFontStyle.textStyle15c101820NunitoW700,
                  ),
                ),
              ],
            ), */
            Center(
              child: Text(
                currentLevel ?? '',

                //  'Hoje',
                textAlign: TextAlign.center,
                style: TextFontStyle.textStyle15c101820NunitoW700,
              ),
            ),
            UIHelper.verticalSpace(20.h),
            StreamBuilder<EvoluationModel>(
              stream: evoluationRxObj.evoluationRxStream,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  currentLevel = snapshot.data?.data?.currentLevel ?? '';

                  return CicularPercentageWidget(
                    points: snapshot.data?.data?.totalPoints?.toString() ?? '',
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
            UIHelper.verticalSpace(60.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.start,

              children: [
                Image.asset(
                  Assets.images.bronze.path,
                  height: 80.h,
                  width: 80.w,
                ),
                UIHelper.horizontalSpace(10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Patamar Bronze',
                      style: TextFontStyle.textStyle16c101820NunitoW700,
                    ),
                    UIHelper.verticalSpace(5.h),
                    Text(
                      '15 pontos para o próximo patamar',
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

            StreamBuilder<CoreTaskModel>(
              stream: coreTaskRxObj.coreTaskRxStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return loadingIndicatorCircle();
                } else if (snapshot.hasData) {
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: snapshot.data?.data?.length,
                    itemBuilder: (_, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: EvoluationEarnPointRegistrationWidget(
                          points:
                              '${snapshot.data?.data![index].points} pontos',
                          subtitle: '${snapshot.data?.data![index].title}',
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
                  return Text('No data Availbe');
                }
              },
            ),

            UIHelper.verticalSpace(10.h),

            CustomButton(
              buttonName: 'Ver todas as tarefas',
              onPressed: () {},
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

            Container(
              width: 1.sw,
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                shadows: [
                  BoxShadow(
                    color: Color(0x0C000000),
                    blurRadius: 13.r,
                    offset: Offset(-3.w, 7.h),
                  ),
                ],
              ),
              child: Row(
                spacing: 5.w,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SvgPicture.asset(
                    height: 40.h,
                    width: 40.w,
                    fit: BoxFit.none,
                    Assets.icons.checkCircleYellowBg,
                  ),

                  Column(
                    spacing: 3.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Estar no patamar ouro',
                        style: TextFontStyle.textStyle15c101820NunitoW700,
                      ),
                      Text(
                        'Atingir pelo menos 100 pontos',
                        style: TextFontStyle.textStyle15c101820NunitoW400,
                      ),
                    ],
                  ),
                ],
              ),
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

            Container(
              width: 1.sw,
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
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
                spacing: 10.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Patamar Bronze',
                    style: TextFontStyle.textStyle16c101820NunitoW700,
                  ),
                  Row(
                    spacing: 5.w,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset(
                        Assets.images.bronze.path,
                        height: 80.h,
                        width: 80.w,
                      ),

                      UIHelper.horizontalSpace(10.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Data da conquista',
                            style: TextFontStyle.textStyle16c101820NunitoW700,
                          ),
                          UIHelper.verticalSpace(5.h),
                          Text(
                            '05 de fevereiro de 2025',
                            style: TextFontStyle.textStyle15c101820NunitoW400,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            UIHelper.verticalSpace(200.h),
          ],
        ),
      ),
    );
  }
}
