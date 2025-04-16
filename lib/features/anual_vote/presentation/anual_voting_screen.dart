import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import '../../../common_widgets/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../widgets/anual_vote_tile_widget.dart';

class AnualVotingScreen extends StatelessWidget {
  const AnualVotingScreen({super.key});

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(10.h),
            Text(
              'Prémios de excelência',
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
                        TextFontStyle.textStyle15c000000NunitoSansSemiBoldw700,
                  ),
                ],
              ),
            ),

            UIHelper.verticalSpace(20.h),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 10,
              itemBuilder: (_, index) {
                return AnualVoteTileWidget(
                  image: Assets.images.userImage2.path,
                  name: 'Adelaide Paiva',
                  desigination: 'Colaborador',
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
