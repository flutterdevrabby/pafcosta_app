import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';
import 'package:pafcosta/common_widgets/waiting_widget.dart';
import 'package:pafcosta/helpers/loading_helper.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

import '../../../common_widgets/custom_body_text_widget.dart';
import '../../../constants/app_constants.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/di.dart';
import '../../../networks/api_acess.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../data/rx_get/model/evolution_model_1d.dart';
import '../data/rx_get/model/evolution_model_1y.dart';
import '../data/rx_get/model/evolution_model_3w.dart';
import '../data/rx_get/model/evolution_model_7d.dart';
import '../widgets/evoluation_1d_widget.dart';
import '../widgets/evoluation_1y_widget.dart';
import '../widgets/evoluation_3w_widget.dart';
import '../widgets/evoluation_7d_widget.dart';

class EvolutionScreen extends StatefulWidget {
  const EvolutionScreen({super.key});

  @override
  State<EvolutionScreen> createState() => _EvolutionScreenState();
}

class _EvolutionScreenState extends State<EvolutionScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 4, vsync: this);

    // Initial API call
    fetchEvolutionData(0);

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        fetchEvolutionData(_tabController.index);
      }
    });
  }

  void fetchEvolutionData(int index) {
    switch (index) {
      case 0:
        evoluation1dRxObj
            .evoluation1DRx(userId: appData.read(kKeyUserId))
            .waitingForFutureWithoutBg();
        break;
      case 1:
        evoluation7dRxObj
            .evoluation7DRx(userId: appData.read(kKeyUserId))
            .waitingForFutureWithoutBg();
        break;
      case 2:
        evoluation3WRxObj
            .evoluation3WRx(userId: appData.read(kKeyUserId))
            .waitingForFutureWithoutBg();
        break;
      case 3:
        evoluation1YRxObj
            .evoluation1YRx(userId: appData.read(kKeyUserId))
            .waitingForFutureWithoutBg();
        break;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(automaticallyImplyLeading: false, title: 'Evolução'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomBodyTextWidget(
              titleText: 'Evolução',
              subTitleText:
                  'Acompanhe o seu progresso e veja o que falta para alcançar o próximo patamar.',
            ),
            Container(
              decoration: ShapeDecoration(
                color: AppColors.cFFFFFF,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.r),
                ),
              ),
              child: TabBar(
                controller: _tabController,
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                labelPadding: EdgeInsets.zero,
                labelStyle: TextFontStyle.textStyle16c101820NunitoW700,
                unselectedLabelStyle:
                    TextFontStyle.textStyle16c101820NunitoW400,
                indicator: ShapeDecoration(
                  color: AppColors.cF1C400,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                ),
                tabs: const [
                  Tab(text: '1d'),
                  Tab(text: '7d'),
                  Tab(text: '3sem'),
                  Tab(text: '1an'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  fetchDataApis<EvoluationModel1D>(
                    stream: evoluation1dRxObj.evoluation1DRxStream,
                    builder:
                        (data) => Evoluation1dWidget(evoluationModel1D: data),
                  ),
                  fetchDataApis<EvoluationModel7D>(
                    stream: evoluation7dRxObj.evoluation7DRxStream,
                    builder:
                        (data) => Evoluation7dWidget(evoluationModel7D: data),
                  ),
                  fetchDataApis<EvoluationModel3W>(
                    stream: evoluation3WRxObj.evoluation3WRxStream,
                    builder:
                        (data) => Evoluation3wWidget(evoluationModel3W: data),
                  ),
                  fetchDataApis<EvoluationModel1Y>(
                    stream: evoluation1YRxObj.evoluation1YRxStream,
                    builder:
                        (data) => Evoluation1yWidget(evoluationModel1Y: data),
                  ),
                ],
              ),
            ),

            UIHelper.verticalSpaceExtraLarge,
          ],
        ),
      ),
    );
  }
}

Widget fetchDataApis<T>({
  required Stream<T> stream,
  required Widget Function(T data) builder,
}) {
  return StreamBuilder<T>(
    stream: stream,
    builder: (_, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return WaitingWidget();
      } else if (snapshot.hasError) {
        return Center(child: Text('Something went wrong'));
      } else if (snapshot.hasData) {
        return builder(snapshot.data as T);
      } else {
        return SizedBox.shrink();
      }
    },
  );
}
