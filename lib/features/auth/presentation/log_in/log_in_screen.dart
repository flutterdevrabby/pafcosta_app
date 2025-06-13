import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/gen/colors.gen.dart';
import 'package:pafcosta/helpers/loading_helper.dart';
import 'package:pafcosta/provider/login_provider.dart';
import 'package:provider/provider.dart';

import '../../../../common_widgets/custom_alert_dialog.dart';
import '../../../../common_widgets/custom_text_form_field.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../constants/validator.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../../networks/api_acess.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          // Background Image
          Container(
            height: 0.50.sh,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Assets.images.loginBackgroundImage.path),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              height: 0.55.sh,
              decoration: BoxDecoration(
                color: AppColors.cF6F6F6,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10.r),
                  topRight: Radius.circular(10.r),
                ),
              ),

              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UIHelper.verticalSpace(30.h),
                      Text(
                        'Iniciar sessão',
                        style: TextFontStyle
                            .textStyle15c000000NunitoSansSemiBoldw700
                            .copyWith(fontSize: 32.sp, fontFamily: 'Nunito'),
                      ),

                      UIHelper.verticalSpace(15.h),
                      Text.rich(
                        TextSpan(
                          text: 'Bem-vindo de volta! ',
                          style:
                              TextFontStyle
                                  .textStyle15c000000NunitoSansSemiBoldw700,
                          children: <TextSpan>[
                            TextSpan(
                              text:
                                  ' Inicie sessão para acompanhar o seu progresso.',
                              style:
                                  TextFontStyle
                                      .textStyle15c101820NunitoSansw400,
                            ),
                          ],
                        ),
                      ),

                      //Email Field
                      UIHelper.verticalSpace(30.h),
                      Text(
                        'Email',
                        style:
                            TextFontStyle
                                .textStyle15c000000NunitoSansSemiBoldw700,
                      ),
                      UIHelper.verticalSpace(10.h),
                      CustomTextFormField(
                        keyboardType: TextInputType.name,
                        validator: emailValidator,
                        textInputAction: TextInputAction.next,
                        controller: _emailController,
                        hintText: 'Email profissional',
                        prefixIcon: Assets.icons.email,
                      ),

                      UIHelper.verticalSpace(20.h),
                      Text(
                        'Palavra-passe',
                        style:
                            TextFontStyle
                                .textStyle15c000000NunitoSansSemiBoldw700,
                      ),
                      UIHelper.verticalSpace(10.h),
                      //Pasword
                      Consumer<LoginProvider>(
                        builder: (context, provider, child) {
                          return CustomTextFormField(
                            obscureText: !provider.passwordVisible,
                            keyboardType: TextInputType.visiblePassword,
                            validator: passwordValidator,
                            textInputAction: TextInputAction.done,
                            controller: _passwordController,
                            hintText: 'Inserir palavra-passe',
                            suffixIcon: IconButton(
                              onPressed: provider.togglePasswordVisibility,
                              icon:
                                  provider.passwordVisible
                                      ? Icon(
                                        Icons.visibility_outlined,
                                        size: 20.sp,
                                        color: AppColors.cB4B6B4,
                                      )
                                      : SvgPicture.asset(
                                        Assets.icons.eyeOff,
                                        width: 24.w,
                                        height: 24.h,
                                        fit: BoxFit.none,
                                      ),
                            ),
                            prefixIcon: Assets.icons.primeLock,
                          );
                        },
                      ),
                      UIHelper.verticalSpace(10.h),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: InkWell(
                          onTap: () {
                            NavigationService.navigateTo(
                              Routes.resetPasswordScreen,
                            );
                          },
                          child: Text(
                            'Esqueceu-se da palavra-passe?',
                            style:
                                TextFontStyle
                                    .textStyle15c000000NunitoSansSemiBoldw700.copyWith(
                                      decoration: TextDecoration.underline,
                                    ),
                          ),
                        ),
                      ),

                      UIHelper.verticalSpace(20.h),

                      //button
                      CustomButton(
                        buttonName: 'Iniciar sessão',
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            postLoginRxObj
                                .postLoginRx(
                                  username:
                                      _emailController.text.trim().toString(),
                                  password:
                                      _passwordController.text
                                          .trim()
                                          .toString(),
                                )
                                .waitingForFutureWithoutBg()
                                .then((success) {
                                  if (success) {
                                    NavigationService.navigateToWithArgs(
                                      Routes.navigationBarScreen,
                                      {"index": 2},
                                    );
                                    showCustomDialog(
                                      subTitleAlign: TextAlign.justify,
                                      // ignore: use_build_context_synchronously
                                      context: context,
                                      icon: Assets.icons.about,
                                      title: 'Tarefa Bónus do Dia!',
                                      subTitle:
                                          'Se hoje, completar a tarefa “Verificação diária dos Equipamentos de Proteção Individual (EPIs)” vale 2 pontos extra! Não perca a oportunidade de ganhar mais pontuação! ',
                                      button1Text: 'Ver tarefas',
                                      button2Text: 'Início',
                                      button1Action: () {
                                        NavigationService.navigateToWithArgs(
                                          Routes.navigationBarScreen,
                                          {"index": 0},
                                        );
                                      },
                                      button2Action: () {
                                        //Home Screen back
                                        NavigationService.goBack;
                                      },
                                      titleTextStyle: TextFontStyle
                                          .textStyle24cF1C400NunitoW700
                                          .copyWith(color: AppColors.cF1C400),
                                    );
                                  }
                                });
                          }
                        },
                        color: AppColors.cF1C400,
                        side: BorderSide.none,
                        textStyle: TextFontStyle.textStyle16c101820Nunitow800,
                        borderRadius: 14.r,
                      ),

                      UIHelper.verticalSpace(20.h),
                      Center(
                        child: Text.rich(
                          TextSpan(
                            text: 'Não tem conta? ',
                            style:
                                TextFontStyle.textStyle15c101820NunitoSansw400,
                            children: <TextSpan>[
                              TextSpan(
                                recognizer:
                                    TapGestureRecognizer()
                                      ..onTap = () {
                                        NavigationService.navigateTo(
                                          Routes.signInScreen,
                                        );
                                      },
                                text: 'Registe-se',
                                style: TextFontStyle
                                    .textStyle15c000000NunitoSansSemiBoldw700
                                    .copyWith(
                                      decoration: TextDecoration.underline,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      UIHelper.verticalSpace(20.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
