import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_text_form_field.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/features/task/widgets/notification_badges.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

import '../../../common_widgets/custom_alert_dialog.dart';
import '../../../common_widgets/custom_appbar.dart';
import '../../../common_widgets/custom_button.dart';
import '../../../gen/colors.gen.dart';
import '../../home/widgets/custom_drawer_widget.dart';

class RecordEvidanceScreen extends StatefulWidget {
  const RecordEvidanceScreen({super.key});

  @override
  State<RecordEvidanceScreen> createState() => _RecordEvidanceScreenState();
}

class _RecordEvidanceScreenState extends State<RecordEvidanceScreen> {
  final TextEditingController tarefaController = TextEditingController();
  final TextEditingController breveController = TextEditingController();
  final TextEditingController nomeController = TextEditingController();

  bool isChecked = false;

  void toogleCheckedUpdated() {
    setState(() {
      isChecked = !isChecked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        leading: BackButton(
          color: AppColors.c000000,
          onPressed: () {
            NavigationService.goBack;
          },
        ),
        height: 60.h,
        backgroundColor: AppColors.cF1C400,
        title: 'Registar Evidência',
        style: TextFontStyle.textStyle18c000000NunitoSansW700,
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
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(10.h),
            Text(
              'Registar Evidência',
              style: TextFontStyle.textStyle24c101820NunitoW700,
            ),
            UIHelper.verticalSpace(5.h),
            Text(
              'Descreva a situação e adicione provas para validar a tarefa.',
              style: TextFontStyle.textStyle15c101820NunitoSansW400,
            ),
            UIHelper.verticalSpace(20.h),
            Text('Tarefa', style: TextFontStyle.textStyle15c101820NunitoW700),
            UIHelper.verticalSpace(10.h),
            CustomTextFormField(
              readOnly: true,
              onTap: () {},
              controller:
                  tarefaController..text = 'Reportar condições inseguras',
              suffixIcon: SvgPicture.asset(
                Assets.icons.arrowDown,
                width: 20.w,
                height: 20.h,
                fit: BoxFit.none,
              ),
            ),

            UIHelper.verticalSpace(20.h),
            Text(
              'Breve descrição',
              style: TextFontStyle.textStyle15c101820NunitoW700,
            ),
            UIHelper.verticalSpace(10.h),
            CustomTextFormField(
              hintText: 'Breve descrição da situação que ocorreu',
              hintStyle: TextFontStyle.textStyle15cB4B6B4NunitoSansw400,
              readOnly: true,
              onTap: () {},
              controller: breveController,
            ),
            UIHelper.verticalSpace(20.h),
            Text(
              'Nome da equipa',
              style: TextFontStyle.textStyle15c101820NunitoW700,
            ),
            UIHelper.verticalSpace(10.h),
            CustomTextFormField(
              hintText: 'Equipa a que pretence',
              hintStyle: TextFontStyle.textStyle15cB4B6B4NunitoSansw400,
              readOnly: true,
              onTap: () {},
              controller: nomeController,
              maxLines: 4,
            ),
            UIHelper.verticalSpace(20.h),
            Text('Anexos', style: TextFontStyle.textStyle15c101820NunitoW700),
            UIHelper.verticalSpace(10.h),
            DottedBorder(
              borderType: BorderType.RRect,
              color: AppColors.c8F9098,

              radius: Radius.circular(14.r),
              //   padding: EdgeInsets.all(6),
              child: ClipRRect(
                //  borderRadius: BorderRadius.all(Radius.circular(12)),
                child: SizedBox(
                  height: 100.h,
                  width: 1.sw,
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          Assets.icons.cloudUpload,
                          width: 30.w,
                          height: 30.h,
                          fit: BoxFit.none,
                        ),
                        Text(
                          'Adicione fotos/vídeos',
                          style: TextFontStyle.textStyle15cB4B6B4NunitoSansw400,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            UIHelper.verticalSpace(20.h),
            Row(
              spacing: 10.w,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                //Check Box
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isChecked = !isChecked;
                    });
                  },
                  child: Container(
                    width: 24.w,
                    height: 24.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.r),
                      shape: BoxShape.rectangle,
                      border: Border.all(
                        color:
                            isChecked ? AppColors.cF1C400 : AppColors.c8F9098,
                        width: 1.w,
                      ),
                      color: isChecked ? AppColors.cF1C400 : Colors.transparent,
                    ),
                    child:
                        isChecked
                            ? Icon(
                              Icons.check,
                              color: AppColors.c000000,
                              size: 20.sp,
                            )
                            : null,
                  ),
                ),

                Expanded(
                  child: Text.rich(
                    TextSpan(
                      text: 'Li e concordo com os ',
                      style: TextFontStyle.textStyle15c101820NunitoSansw400,
                      children: <TextSpan>[
                        TextSpan(
                          text: 'Termos e Condições ',
                          style: TextFontStyle
                              .textStyle15c000000NunitoSansSemiBoldw700
                              .copyWith(decoration: TextDecoration.underline),
                        ),
                        TextSpan(
                          text: 'e com a ',
                          style: TextFontStyle.textStyle15c101820NunitoSansw400,
                        ),
                        TextSpan(
                          text: 'Política de Privacidade.',
                          style: TextFontStyle
                              .textStyle15c000000NunitoSansSemiBoldw700
                              .copyWith(decoration: TextDecoration.underline),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(20.h),
            CustomButton(
              buttonName: 'Enviar',
              onPressed: () {
                showCustomDialog(
                  button1Action: () {
                    NavigationService.goBack;
                  },
                  button2Action: () {
                    NavigationService.navigateTo(Routes.homeScreen);
                  },
                  context: context,
                  titleAlign: TextAlign.center,
                  subTitleAlign: TextAlign.justify,
                  icon: Assets.icons.checkCircleGreenBg,
                  title: 'Evidência registada com sucesso!',
                  button1Text: 'Tarefas',
                  button2Text: 'Início',
                  titleTextStyle: TextFontStyle.textStyle24cF1C400NunitoW700
                      .copyWith(color: AppColors.c28A745),

                  subTitle:
                      'A sua evidência foi enviada para validação. Após aprovação, ganhará os respetivos pontos conforme a tarefa registada. Obrigado por contribuir para a segurança!',
                );
              },
              color: AppColors.cF1C400,
              side: BorderSide.none,
              textStyle: TextFontStyle.textStyle16c101820Nunitow800,
              borderRadius: 14.r,
            ),
          ],
        ),
      ),
    );
  }
}
