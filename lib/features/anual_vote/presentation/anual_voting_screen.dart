import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/waiting_widget.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:pafcosta/helpers/navigation_service.dart';

import '../../../common_widgets/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_acess.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../data/rx_get_vote/models/vote_model.dart';
import '../widgets/anual_vote_tile_widget.dart';

class AnualVotingScreen extends StatefulWidget {
  const AnualVotingScreen({super.key});

  @override
  State<AnualVotingScreen> createState() => _AnualVotingScreenState();
}

class _AnualVotingScreenState extends State<AnualVotingScreen> {
  @override
  void initState() {
    super.initState();

    getVoteRxObj.getVoteRx();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        title: 'Votação Anual',
        leading: BackButton(
          color: AppColors.c000000,
          onPressed: () {
            NavigationService.navigateToWithArgs(Routes.navigationBarScreen, {
              "index": 2,
            });
          },
        ),
      ),

      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: StreamBuilder<VoteModel>(
          stream: getVoteRxObj.getVoteRxStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return WaitingWidget();
            } else if (!snapshot.hasData ||
                snapshot.data?.data == null ||
                snapshot.data!.data!.isEmpty) {
              return Center(child: Text('Voter not Available'));
            } else if (snapshot.hasData) {
              VoteModel? voteModel = snapshot.data;

              var title = voteModel?.data
                  ?.map((e) => e.title)
                  .whereType<String>()
                  .join(', ');

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIHelper.verticalSpace(10.h),
                  Text(
                    title ?? '',

                    style: TextFontStyle.textStyle24c101820NunitoW700,
                  ),
                  UIHelper.verticalSpace(5.h),

                  Text.rich(
                    TextSpan(
                      text:
                          'Vote no colaborador que considera ser o melhor exemplo de boas práticas. Cada colaborador só pode votar',
                      style: TextFontStyle.textStyle15c101820NunitoSansW400,
                      children: <TextSpan>[
                        TextSpan(
                          text: ' numa única pessoa.',
                          style:
                              TextFontStyle
                                  .textStyle15c000000NunitoSansSemiBoldw700,
                        ),
                      ],
                    ),
                  ),

                  UIHelper.verticalSpace(20.h),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: voteModel?.data?.length,
                    itemBuilder: (_, index) {
                      var data = voteModel?.data?[index].users?[index];
                      return AnualVoteTileWidget(
                        voteUserId: data?.id ?? 0,
                        votingId: voteModel?.data?[index].id ?? 0,
                        image: data?.avatar ?? '',
                        name: data?.name ?? '',
                        desigination: data?.jobPositionLabel ?? '',
                      );
                    },
                  ),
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
