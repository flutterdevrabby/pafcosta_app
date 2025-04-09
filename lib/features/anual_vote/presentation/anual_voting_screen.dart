import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:pafcosta/helpers/navigation_service.dart';

import '../../../common_widgets/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../../task/widgets/notification_badges.dart';
import '../widgets/anual_vote_tile_widget.dart';

class AnualVotingScreen extends StatelessWidget {
  const AnualVotingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        automaticallyImplyLeading: false,
        height: 60.h,
        backgroundColor: AppColors.cF1C400,
        title: 'Votação Anual',
        style: TextFontStyle.textStyle18c000000NunitoSansW700.copyWith(
          fontFamily: 'Nunito',
        ),
        leading: BackButton(
          color: AppColors.c000000,
          onPressed: () {
            NavigationService.navigateTo(Routes.navigationBarScreen);
          },
        ),
        actions: [
          NotificationBadge(notificationCount: 3, onTap: () {}),
          UIHelper.horizontalSpace(5.w),
          Builder(
            builder:
                (context) => IconButton(
                  icon: SvgPicture.asset(
                    Assets.icons.menuBar,
                    width: 25.w,
                    height: 25.h,
                    fit: BoxFit.none,
                    colorFilter: ColorFilter.mode(
                      AppColors.c000000,
                      BlendMode.srcIn,
                    ),
                  ),
                  onPressed: () {
                    Scaffold.of(context).openEndDrawer();
                  },
                ),
          ),
        ],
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
