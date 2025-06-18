import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/constants/text_font_style.dart';

import '../../../common_widgets/custom_alert_dialog.dart';
import '../../../common_widgets/custom_button.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/navigation_service.dart';

class PointCardWidget extends StatelessWidget {
  const PointCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.w),
        color: AppColors.cffffff,
      ),
      child: Column(
        spacing: 5.h,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Registo de picagens',
            style: TextFontStyle.textStyle16c000000Inter600,
          ),

          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Registe a entrada e saída para ganhar pontos!',
                  style: TextFontStyle.textStyle15c101820NunitoW400,
                ),
              ),

              CustomButton(
                side: BorderSide.none,
                borderRadius: 14.r,
                buttonName: 'Entrar',
                width: 100.w,
                height: 50.h,
                onPressed: () {
                  showCustomDialog(
                    titleAlign: TextAlign.center,
                    subTitleAlign: TextAlign.justify,
                    // ignore: use_build_context_synchronously
                    context: context,
                    icon: Assets.icons.checkCircleGreenBg,
                    title: 'Publicação enviada com sucesso!',
                    subTitle:
                        'A sua publicação ficará disponível assim que for aprovada pelo moderador. Receberá uma notificação assim que for aprovada ou, caso seja rejeitada, com o motivo correspondente.',
                    button2Text: 'Voltar',
                    button2Action: () {
                      NavigationService.goBack;
                    },
                    titleTextStyle: TextFontStyle.textStyle24cF1C400NunitoW700
                        .copyWith(color: AppColors.c28A745),
                  );
                },
                textStyle: TextFontStyle.textStyle16c000000Inter700,
                color: AppColors.cF1C400,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
