import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/gen/colors.gen.dart';
import 'package:provider/provider.dart';

import '../../../../common_widgets/custom_text_form_field.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../constants/validator.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../../provider/reset_password_provider.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.light,
      ),
    );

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
                        'Reset Password',
                        style: TextFontStyle
                            .textStyle15c000000NunitoSansSemiBoldw700
                            .copyWith(fontSize: 32.sp, fontFamily: 'Nunito'),
                      ),

                      UIHelper.verticalSpace(15.h),
                      Text.rich(
                        TextSpan(
                          text: 'reset ',
                          style:
                              TextFontStyle
                                  .textStyle15c000000NunitoSansSemiBoldw700,
                          children: <TextSpan>[
                            TextSpan(
                              text: ' password',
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
                        'Password',
                        style:
                            TextFontStyle
                                .textStyle15c000000NunitoSansSemiBoldw700,
                      ),
                      UIHelper.verticalSpace(10.h),
                      //Pasword
                      Consumer<ResetPasswordProvider>(
                        builder: (context, provider, child) {
                          return CustomTextFormField(
                            obscureText: !provider.passwordVisible,
                            keyboardType: TextInputType.visiblePassword,
                            validator: passwordValidator,
                            textInputAction: TextInputAction.next,
                            controller: _passwordController,
                            hintText: 'Password',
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

                      ///
                      ///
                      ///
                      Text(
                        'Confirm Password',
                        style:
                            TextFontStyle
                                .textStyle15c000000NunitoSansSemiBoldw700,
                      ),
                      UIHelper.verticalSpace(10.h),
                      //Confirm Password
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
                            textInputAction: TextInputAction.done,
                            controller: _confirmPasswordController,
                            hintText: 'Confirm Password',
                            suffixIcon: IconButton(
                              onPressed:
                                  provider.toggleConfirmPasswordVisibility,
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

                      //button
                      CustomButton(
                        buttonName: 'Reset Password',
                        onPressed: () {
                          // if(_formKey.currentState!.validate()){
                          NavigationService.navigateToReplacement(
                            Routes.logInScreen,
                          );
                          //}
                        },
                        color: AppColors.cF1C400,
                        side: BorderSide.none,
                        textStyle: TextFontStyle.textStyle16c101820Nunitow800,
                        borderRadius: 14.r,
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
