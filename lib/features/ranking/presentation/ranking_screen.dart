import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';

import '../../../common_widgets/custom_body_text_widget.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../widgets/chart_item_widget.dart';
import '../widgets/pie_chart_widget.dart';
import '../widgets/ranking_level_card_widget.dart';

class RankingScreen extends StatefulWidget {
  const RankingScreen({super.key});

  @override
  State<RankingScreen> createState() => _RankingScreenState();
}

class _RankingScreenState extends State<RankingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(title: 'Ranking', automaticallyImplyLeading: false),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
       

          children: [
            // Body Text
            CustomBodyTextWidget(
              titleText: 'Ranking',
              subTitleText:
                  'Veja a sua posição no ranking e continue a acumular pontos.',
            ),

            // Ranking Level Card WIdget
            RankingLevelCardWidget(
              imageAvater: Assets.images.avatar.path,
              name: 'João Silva',
              level: 'Patamar Bronze',
              points: '45 pontos',
            ),

            /// Graph
            PieChartWidget(),

            UIHelper.verticalSpace(20.h),
            ChartItemWidget(color: AppColors.cFFFFFF, label: 'Sem patamar'),
            UIHelper.verticalSpace(10.h),
            ChartItemWidget(
              color: AppColors.c934830,
              label: 'Patamar bronze, alcançar pelo menos 30 pontos',
            ),
            UIHelper.verticalSpace(10.h),
            ChartItemWidget(
              color: AppColors.cB4B6B4,
              label: 'Patamar prata, alcançar pelo menos 60 pontos',
            ),
            UIHelper.verticalSpace(10.h),
            ChartItemWidget(
              color: AppColors.cBD9B16,
              label: 'Patamar ouro, alcançar pelo menos 100 pontos',
            ),

            UIHelper.verticalSpace(150.h),
          ],
        ),
      ),
    );
  }
}
