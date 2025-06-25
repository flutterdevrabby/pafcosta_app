import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../common_widgets/custom_appbar.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../common_widgets/waiting_widget.dart';
import '../../../networks/api_acess.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../../social/data/model/get_social_post_model.dart';
import '../widgets/publication_history_widget.dart';

class PublicationHistoryScreen extends StatefulWidget {
  const PublicationHistoryScreen({super.key});

  @override
  State<PublicationHistoryScreen> createState() =>
      _PublicationHistoryScreenState();
}

class _PublicationHistoryScreenState extends State<PublicationHistoryScreen> {
  @override
  void initState() {
    super.initState();

    getSocailPostRxObj.getSocialPostRx();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        title: 'Histórico de Publicações',
        leading: BackButton(
          color: AppColors.c000000,
          onPressed: () {
            NavigationService.goBack;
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
              'Histórico de Publicações',
              style: TextFontStyle.textStyle24c101820NunitoW700,
            ),
            UIHelper.verticalSpace(5.h),
            Text(
              'Consulte todas as suas publicações e o respetivo estado.',
              style: TextFontStyle.textStyle15c101820NunitoSansW400,
            ),

            UIHelper.verticalSpace(20.h),

            StreamBuilder<GetSocialPostModel>(
              stream: getSocailPostRxObj.getSocialPostRxStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return WaitingWidget();
                } else if (!snapshot.hasData || snapshot.data!.data!.isEmpty) {
                  return Center(child: Text('No Data Available'));
                } else if (snapshot.hasData) {
                  GetSocialPostModel? getSocialPostModel = snapshot.data;

                  return ListView.builder(
                    itemCount: getSocialPostModel?.data?.length,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (_, index) {
                      var data = getSocialPostModel?.data?[index];
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),

                        child: PublicHistoryTileWidget(
                          historyStatus:
                              data?.status == 'approved'
                                  ? data?.statusLabel ?? ''
                                  : data?.status == 'pending'
                                  ? data?.statusLabel ?? ''
                                  : data?.status == 'rejected'
                                  ? data?.statusLabel ?? ''
                                  : 'none',
                          time:
                              data?.createdAt != null
                                  ? DateFormat("HH:mm").format(data!.createdAt!)
                                  : '',
                          image: data?.featuredImage ?? '',
                          content: data?.content ?? '',

                          backgroundColor:
                              data?.status == 'approved'
                                  ? AppColors.c28A745
                                  : data?.status == 'pending'
                                  ? AppColors.cFFA500
                                  : data?.status == 'rejected'
                                  ? AppColors.cDC3545
                                  : Colors.grey,
                        ),
                      );
                    },
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),

            //todays List of Task Items
            /*    StreamBuilder<HistoryTaskModel>(
              stream: historyTaskRxObj.historyTaskRxStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: WaitingWidget());
                } else if (snapshot.hasData) {
                  return Center(child: Text('Something went wrong'));
                } else if (snapshot.hasData) {
                  return ListView.builder(
                    itemCount: snapshot.data?.data?.length,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (_, index) {
                      final data = snapshot.data?.data?[index];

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
                          isTask: data?.status ?? '',
                          time: DateFormat("HH:mm").format(
                            DateFormat(
                              "dd/MM/yyyy HH:mm:ss",
                            ).parse(data?.datetimeSubmission ?? ''),
                          ),
                          points: '${data?.basePoints ?? ''} pontos ganhos',
                          title: data?.parentTask?.title ?? '',
                          subtitle: data?.parentTask?.description ?? '',

                          /*   isTask: 'Aprovado',
                          time: '08:30',
                          points: '0.1 pontos ganhos',
                          title: 'Registo de picagens',







                          subtitle: 'Entrada ao trabalho.', */
                        ),
                      );
                    },
                  );
                } else {
                  // return Text('No data found');
                  return SizedBox.shrink();
                }
              },
            ), */
            /*   UIHelper.verticalSpace(20.h),
            Text(
              'Ontem - quinta-feira, 13 de fevereiro de 2025',
              style: TextFontStyle.textStyle15c101820NunitoW700,
            ),
            UIHelper.verticalSpace(20.h),

            //Yeasterday List of Task Items
            ListView.builder(
              itemCount: 10,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (_, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  child: TaskHistoryTileWidget(
                    backgroundColor: AppColors.cFFA500,
                    taskStatus: 'Pendentes',
                    time: '08:30',
                    points: '0.1 pontos ganhos',
                    title: 'Registo de picagens',
                    subtitle: 'Entrada ao trabalho.',
                  ),
                );
              },
            ),
            CustomButton(
              color: AppColors.cF1C400,
              borderRadius: 15.r,
              side: BorderSide.none,
              textStyle: TextFontStyle.textStyle16c101820NunitoW800,
              height: 0.h,
              padding: EdgeInsets.symmetric(vertical: 18.h),
              buttonName: 'Ver todo o histórico',
              onPressed: () {},
            ), */

            //  UIHelper.verticalSpaceMediumLarge,
          ],
        ),
      ),
    );
  }
}
