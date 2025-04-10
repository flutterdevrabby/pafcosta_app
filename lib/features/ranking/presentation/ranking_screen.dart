import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../widgets/chart_Item_widget.dart';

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
      appBar: CustomAppBar(
      
        title: 'Ranking', automaticallyImplyLeading: false,),

      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(10.h),
            Text('Ranking', style: TextFontStyle.textStyle24c101820NunitoW700),
            UIHelper.verticalSpace(5.h),
            Text(
              'Veja a sua posição no ranking e continue a acumular pontos.',
              style: TextFontStyle.textStyle15c101820NunitoSansW400,
            ),
            UIHelper.verticalSpace(20.h),

            Container(
              width: 1.sw,
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.r),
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
                mainAxisAlignment: MainAxisAlignment.start,
                //    mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    Assets.images.avatar.path,
                    width: 80.w,
                    height: 80.h,
                    fit: BoxFit.cover,
                  ),
                  UIHelper.horizontalSpace(10.w),
                  Column(
                    spacing: 5.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'João Silva',
                        style: TextFontStyle.textStyle15c101820NunitoW700,
                      ),
                      Text(
                        'Patamar Bronze',
                        style: TextFontStyle.textStyle15c101820NunitoSansW700,
                      ),
                      Text(
                        '45 pontos',
                        style: TextFontStyle.textStyle15c101820NunitoSansW700,
                      ),
                    ],
                  ),
                  Spacer(),
                  CustomButton(
                    borderRadius: 15.r,
                    width: 90.w,
                    height: 80.h,
                    textStyle: TextFontStyle.textStyle15c101820NunitoW700,
                    color: AppColors.cFFFFFF,
                    side: BorderSide(color: AppColors.cF1C400, width: 1.w),
                    buttonName: '  50º\nlugar',
                    onPressed: () {},
                  ),
                ],
              ),
            ),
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
          ],
        ),
      ),
    );
  }
}
