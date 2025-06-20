import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';
import 'package:pafcosta/common_widgets/waiting_widget.dart';

import '../../../common_widgets/custom_body_text_widget.dart';
import '../../../constants/app_constants.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/di.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_acess.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../data/models/ranking_model.dart';
import '../model/pie_chart_model.dart';
import '../widgets/chart_Item_widget_2.dart';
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
    rankingLevelRxObj.rankingLevelRx(userId: appData.read(kKeyUserId));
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
        child: StreamBuilder<RankingLevelModel>(
          stream: rankingLevelRxObj.rankingLevelRxStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: WaitingWidget());
            } else if (snapshot.hasError) {
              return Center(child: Text('Something went wrong'));
            } else if (snapshot.hasData) {
              var rankData = snapshot.data?.data;
              final colors = [
                AppColors.cFFFFFF,
                AppColors.c934830,
                AppColors.cB4B6B4,
                AppColors.cBD9B16,
              ];

              // Build the pie chart data list ONCE
              final pieChartList =
                  (rankData?.globalLevelsDistribution ?? [])
                      .asMap()
                      .entries
                      .map((entry) {
                        final index = entry.key;
                        final e = entry.value;
                        return PieChartModel(
                          color: colors[index % colors.length],
                          title: e.userCount.toString(),
                        );
                      })
                      .toList();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                     TextButton(onPressed: (){
                 postLikeRxObj.postLikeRx(id: 393);
              }, child: Text('Click here')),
                  // Body Text
                  CustomBodyTextWidget(
                    titleText: 'Ranking',
                    subTitleText:
                        'Veja a sua posição no ranking e continue a acumular pontos.',
                  ),

                  // Ranking Level Card Widget
                  RankingLevelCardWidget(
                    imageAvater: rankData?.userRanking?.avatarUrl ?? '',
                    name: rankData?.userRanking?.name ?? '',
                    level: rankData?.userRanking?.currentUserLevel ?? '',
                    points:
                        '${rankData?.userRanking?.totalUserPoints ?? ''} pontos',
                    rankPosition:
                        rankData?.userRanking?.userRankingPosition ?? '',
                  ),

                  // Single Pie Chart
                  PieChartWidget(pieChartList: pieChartList),

                  UIHelper.verticalSpace(20.h),

                  // List of chart items
                  ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: rankData?.globalLevelsDistribution?.length ?? 0,
                    itemBuilder: (_, index) {
                      var data = rankData?.globalLevelsDistribution?[index];
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: ChartItemWidget(
                          index: index,levelName: data?.level ?? '',
                          minPoints: data?.minPoints ?? '',
                        ),
                      );
                    },
                  ),

                  UIHelper.verticalSpace(150.h),
                ],
              );
            } else {
              return SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
