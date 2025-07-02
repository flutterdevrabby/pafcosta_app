import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_text_form_field.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/constants/validator.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/helpers/loading_helper.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import 'package:provider/provider.dart';

import '../../../../common_widgets/custom_appbar.dart';
import '../../../../common_widgets/custom_button.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/api_acess.dart';
import '../../../../provider/reset_password_provider.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _nifController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        automaticallyImplyLeading: true,
        actions: [],
        leading: BackButton(
          color: AppColors.c000000,
          onPressed: () {
            NavigationService.goBack;
          },
        ),
        backgroundColor: AppColors.scaffoldBackgroundColor,
        title: 'Recuperar palavra-passe',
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
                  children: <TextSpan>[
                    TextSpan(
                      text: 'Insira o seu ',
                      style: TextFontStyle.textStyle15c101820NunitoSansw400,
                    ),
                    TextSpan(
                      text: 'NIF ',
                      style:
                          TextFontStyle
                              .textStyle15c000000NunitoSansSemiBoldw700,
                    ),
                    TextSpan(
                      text: 'e a ',
                      style: TextFontStyle.textStyle15c101820NunitoSansw400,
                    ),
                    TextSpan(
                      text: 'nova palavra-passe. ',
                      style:
                          TextFontStyle
                              .textStyle15c000000NunitoSansSemiBoldw700,
                    ),
                    TextSpan(
                      text: 'Depois, clique em ',
                      style: TextFontStyle.textStyle15c101820NunitoSansw400,
                    ),
                    TextSpan(
                      text: '“Enviar”. ',
                      style:
                          TextFontStyle
                              .textStyle15c000000NunitoSansSemiBoldw700,
                    ),
                    TextSpan(
                      text: 'Irá receber um ',
                      style: TextFontStyle.textStyle15c101820NunitoSansw400,
                    ),
                    TextSpan(
                      text: 'código de verificação ',
                      style:
                          TextFontStyle
                              .textStyle15c000000NunitoSansSemiBoldw700,
                    ),
                    TextSpan(
                      text: 'no seu email.',
                      style: TextFontStyle.textStyle15c101820NunitoSansw400,
                    ),
                  ],
                ),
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

                  if (value.length != 9) {
                    return 'The NIF must have exactly 9 digits';
                  }
                  null;
                  return null;
                },
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                controller: _nifController,

                hintText: 'Número de identificação fiscal',
                prefixIcon: Assets.icons.address,
                inputFormatters: [
                  // digit only
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(9),
                ],

                prefixIconColorFilter: ColorFilter.mode(
                  AppColors.c8F9098,
                  BlendMode.srcIn,
                ),
              ),

              //Palavra
              UIHelper.verticalSpace(20.h),
              Text(
                'Nova palavra-passe',
                style: TextFontStyle.textStyle15c000000NunitoSansSemiBoldw700,
              ),
              UIHelper.verticalSpace(10.h),
              Consumer<ResetPasswordProvider>(
                builder: (context, provider, child) {
                  return CustomTextFormField(
                    obscureText: !provider.passwordVisible,
                    keyboardType: TextInputType.visiblePassword,
                    validator: passwordValidator,
                    textInputAction: TextInputAction.next,
                    controller: _passwordController,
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

                    prefixIcon: Assets.icons.primeLock,
                  );
                },
              ),
              UIHelper.verticalSpace(20.h),
              Consumer<ResetPasswordProvider>(
                builder: (context, provider, child) {
                  return CustomTextFormField(
                    obscureText: !provider.confirmPasswordVisible,
                    keyboardType: TextInputType.visiblePassword,
                    validator:
                        (value) => confirmPasswordValidator(
                          value,
                          _passwordController.text,
                        ),
                    textInputAction: TextInputAction.next,
                    controller: _confirmController,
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
                    prefixIcon: Assets.icons.primeLock,
                  );
                },
              ),

              UIHelper.verticalSpace(20.h),

              CustomButton(
                buttonName: 'Enviar',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    passwordResetRxObj
                        .passwordResetRx(
                          nif: _nifController.text.toString(),
                          newPassword: _passwordController.text.toString(),
                        )
                        .waitingForFutureWithoutBg()
                        .then((success) {
                          if (success) {
                            ToastUtil.showShortToast(
                              title: 'Verification code sent to your email',
                              message: '',
                            );
                            NavigationService.popAndReplaceWihArgs(
                              Routes.otpScreen,
                              {"nif": _nifController.text.toString()},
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
            ],
          ),
        ),
      ),
    );
  }
}
