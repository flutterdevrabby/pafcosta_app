import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_text_form_field.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/constants/validator.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import 'package:provider/provider.dart';

import '../../../../common_widgets/custom_appbar.dart';
import '../../../../common_widgets/custom_button.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../provider/sign_in_provider.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _cargoController = TextEditingController();
  final TextEditingController _anosController = TextEditingController();
  final TextEditingController _palavraController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool isChecked = false;

  void toogleCheckedUpdated() {
    setState(() {
      isChecked = !isChecked;
    });
  }

  bool isCargoChecked = false;

  void toogleCargoCheckedUpdated() {
    setState(() {
      isCargoChecked = !isCargoChecked;
    });
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.light,
    ));
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: CustomAppBar(
        actions: [],
        backgroundColor: AppColors.scaffoldBackgroundColor,
        title: 'Register',
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        physics: BouncingScrollPhysics(),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  text: 'Bem-vindo! ',
                  style: TextFontStyle.textStyle15c000000NunitoSansSemiBoldw700,
                  children: <TextSpan>[
                    TextSpan(
                      text:
                          'Faça o seu registo para começar a ganhar pontos e contribuir para um ambiente de trabalho mais seguro.',
                      style: TextFontStyle.textStyle15c101820NunitoSansw400,
                    ),
                  ],
                ),
              ),

              //name Field
              UIHelper.verticalSpace(20.h),
              Text(
                'Nome',
                style: TextFontStyle.textStyle15c000000NunitoSansSemiBoldw700,
              ),

              UIHelper.verticalSpace(10.h),
              CustomTextFormField(
                validator: nameValidator,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                controller: _nameController,
                hintText: 'Nome Apelido',
                prefixIcon: SvgPicture.asset(
                  Assets.icons.profile,
                  width: 24.w,
                  height: 24.h,
                  fit: BoxFit.none,
                ),
              ),

              //Email Field
              UIHelper.verticalSpace(20.h),
              Text(
                'Email',
                style: TextFontStyle.textStyle15c000000NunitoSansSemiBoldw700,
              ),
              UIHelper.verticalSpace(10.h),
              CustomTextFormField(
                keyboardType: TextInputType.name,
                validator: emailValidator,
                textInputAction: TextInputAction.next,
                controller: _emailController,
                hintText: 'Email profissional',
                prefixIcon: SvgPicture.asset(
                  Assets.icons.email,
                  width: 24.w,
                  height: 24.h,
                  fit: BoxFit.none,
                ),
              ),

              //Cargo na empresa
              UIHelper.verticalSpace(20.h),
              Row(
                children: [
                  //Check Box
                  GestureDetector(
                    onTap: () {
                      toogleCargoCheckedUpdated();
                    },
                    child: Container(
                      width: 24.w,
                      height: 24.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6.r),
                        shape: BoxShape.rectangle,
                        border: Border.all(
                          color:
                              isCargoChecked
                                  ? AppColors.cF1C400
                                  : AppColors.c8F9098,
                          width: 1.w,
                        ),
                        color:
                            isCargoChecked
                                ? AppColors.cF1C400
                                : Colors.transparent,
                      ),
                      child:
                          isCargoChecked
                              ? Icon(
                                Icons.check,
                                color: AppColors.c000000,
                                size: 20.sp,
                              )
                              : null,
                    ),
                  ),
                  UIHelper.horizontalSpace(10.w),
                  Text(
                    'Cargo na empresa',
                    style:
                        TextFontStyle.textStyle15c000000NunitoSansSemiBoldw700,
                  ),
                ],
              ),
              UIHelper.verticalSpace(20.h),
              Text(
                'NIF',
                style: TextFontStyle.textStyle15c000000NunitoSansSemiBoldw700,
              ),
              UIHelper.verticalSpace(10.h),
              CustomTextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  null;
                  return null;
                },
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                controller: _cargoController,
                hintText: 'Portuguese VAT number',
                prefixIcon: SvgPicture.asset(
                  Assets.icons.pencilLabel,
                  width: 24.w,
                  height: 24.h,
                  fit: BoxFit.none,
                ),
              ),
              //Anos na empresa
              UIHelper.verticalSpace(20.h),
              Text(
                'Anos na empresa',
                style: TextFontStyle.textStyle15c000000NunitoSansSemiBoldw700,
              ),
              UIHelper.verticalSpace(10.h),
              CustomTextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  null;
                  return null;
                },
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                controller: _anosController,
                hintText: '2 anos',
                prefixIcon: SvgPicture.asset(
                  Assets.icons.calendarOutline,
                  width: 24.w,
                  height: 24.h,
                  fit: BoxFit.none,
                ),
              ),
              //Palavra
              UIHelper.verticalSpace(20.h),
              Text(
                'Palavra-passe',
                style: TextFontStyle.textStyle15c000000NunitoSansSemiBoldw700,
              ),
              UIHelper.verticalSpace(10.h),
              Consumer<SignupProvider>(
                builder: (context, provider, child) {
                  return CustomTextFormField(
                    obscureText: !provider.passwordVisible,
                    keyboardType: TextInputType.visiblePassword,
                    validator: passwordValidator,
                    textInputAction: TextInputAction.next,
                    controller: _palavraController,
                    hintText: 'Criar palavra-passe',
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

                    prefixIcon: SvgPicture.asset(
                      Assets.icons.primeLock,
                      width: 24.w,
                      height: 24.h,
                      fit: BoxFit.none,
                    ),
                  );
                },
              ),
              UIHelper.verticalSpace(20.h),
              Consumer<SignupProvider>(
                builder: (context, provider, child) {
                  return CustomTextFormField(
                    obscureText: !provider.confirmPasswordVisible,
                    keyboardType: TextInputType.visiblePassword,
                    validator:
                        (value) => confirmPasswordValidator(
                          value,
                          _palavraController.text,
                        ),
                    textInputAction: TextInputAction.next,
                    controller: _nameController,
                    hintText: 'Confirmar palavra-passe',
                    suffixIcon: IconButton(
                      onPressed: provider.toggleConfirmPasswordVisibility,
                      icon:
                          provider.confirmPasswordVisible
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
                    prefixIcon: SvgPicture.asset(
                      Assets.icons.primeLock,
                      width: 24.w,
                      height: 24.h,
                      fit: BoxFit.none,
                    ),
                  );
                },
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
                      toogleCheckedUpdated();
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
                        color:
                            isChecked ? AppColors.cF1C400 : Colors.transparent,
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
                            style:
                                TextFontStyle.textStyle15c101820NunitoSansw400,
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
                buttonName: 'Registar',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {}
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
                    text: 'Tem alguma conta? ',
                    style: TextFontStyle.textStyle15c101820NunitoSansw400,
                    children: <TextSpan>[
                      TextSpan(
                        recognizer:
                            TapGestureRecognizer()
                              ..onTap = () {
                                NavigationService.navigateTo(
                                  Routes.logInScreen,
                                );
                              },
                        text: 'Inicie sessão',
                        style: TextFontStyle
                            .textStyle15c000000NunitoSansSemiBoldw700
                            .copyWith(decoration: TextDecoration.underline),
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
    );
  }
}
