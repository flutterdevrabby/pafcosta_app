import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';
import 'package:pafcosta/common_widgets/loading_indicators.dart';
import 'package:pafcosta/features/ranking/widgets/chart_Item_widget_2.dart';

import '../../../common_widgets/custom_body_text_widget.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_acess.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../data/models/ranking_model.dart';
import '../model/pie_chart_model.dart';
import '../widgets/pie_chart_widget.dart';
import '../widgets/ranking_level_card_widget.dart';

class RankingScreen extends StatefulWidget {
  const RankingScreen({super.key});

  @override
  State<RankingScreen> createState() => _RankingScreenState();
}

class _RankingScreenState extends State<RankingScreen> {
  @override
  void initState() {
    rankingLevelRxObj.rankingLevelRx();
    super.initState();
  }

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
            StreamBuilder<RankingLevelModel>(
              stream: rankingLevelRxObj.rankingLevelRxStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: loadingIndicatorCircle());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Something went wrong'));
                } else if (snapshot.hasData) {
                  // Example color list, you can customize or generate as needed
                  final colors = [
                    AppColors.cFFFFFF,
                    AppColors.c934830,
                    AppColors.cB4B6B4,
                    AppColors.cBD9B16,
                  ];

                  // Build the pie chart data list
                  final pieChartList =
                      snapshot.data!.data!.asMap().entries.map((entry) {
                        final index = entry.key;
                        final e = entry.value;
                        return PieChartModel(
                          color: colors[index % colors.length],
                          title: e.maxPoints.toString(),
                        );
                      }).toList();

                  return PieChartWidget(pieChartList: pieChartList);
                } else {
                  return SizedBox.shrink();
                }
              },
            ),

            UIHelper.verticalSpace(20.h),
            StreamBuilder<RankingLevelModel>(
              stream: rankingLevelRxObj.rankingLevelRxStream,
              builder: (_, snapshot) {
                if (snapshot.hasData) {
                  return ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: snapshot.data!.data!.length,
                    itemBuilder: (_, index) {
                      var data = snapshot.data!.data![index];
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: ChartItemWidget(
                          index: index,
                          label: data.name ?? '',
                        ),
                      );
                    },
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),

            /*  ChartItemWidget(color: AppColors.cFFFFFF, label: 'Sem patamar'),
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
            ), */
            UIHelper.verticalSpace(150.h),
          ],
        ),
      ),
    );
  }
}
