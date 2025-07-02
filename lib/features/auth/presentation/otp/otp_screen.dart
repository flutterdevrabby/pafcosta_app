import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_text_form_field.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/helpers/loading_helper.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

import '../../../../common_widgets/custom_appbar.dart';
import '../../../../common_widgets/custom_button.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../networks/api_acess.dart';

class OtpScreen extends StatefulWidget {
  final String nif;
  const OtpScreen({super.key, required this.nif});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController _nifController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nifController.text = widget.nif;
  }

  @override
  void dispose() {
    _nifController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        actions: [],
        automaticallyImplyLeading: true,
        backgroundColor: AppColors.scaffoldBackgroundColor,
        title: 'Finalizar recuperação',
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
                      text: 'Insira o código de verificação ',
                      style:
                          TextFontStyle
                              .textStyle15c000000NunitoSansSemiBoldw700,
                    ),
                    TextSpan(
                      text: ' que recebeu no seu email. O código tem ',
                      style: TextFontStyle.textStyle15c101820NunitoSansw400,
                    ),
                    TextSpan(
                      text: '15 minutos de validade:',
                      style:
                          TextFontStyle
                              .textStyle15c000000NunitoSansSemiBoldw700,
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
                controller: _nifController,
                readOnly: true,
                hintText: 'Número de identificação fiscal',
                prefixIcon: Assets.icons.address,

                /*  inputFormatters: [
                  // digit only
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(9),
                ], */
                prefixIconColorFilter: ColorFilter.mode(
                  AppColors.c8F9098,
                  BlendMode.srcIn,
                ),
              ),

              //Palavra
              UIHelper.verticalSpace(20.h),
              Text(
                'Código de verificação',
                style: TextFontStyle.textStyle15c000000NunitoSansSemiBoldw700,
              ),
              UIHelper.verticalSpace(10.h),
              CustomTextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }

                  if (value.length != 6) {
                    return 'Enter your 6 digit otp';
                  }
                  null;
                  return null;
                },
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                controller: _otpController,
                hintText: 'Insira o código de verificação',
                prefixIcon: Assets.icons.primeKey,
                inputFormatters: [
                  // digit only
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(6),
                ],

                prefixIconColorFilter: ColorFilter.mode(
                  AppColors.c8F9098,
                  BlendMode.srcIn,
                ),
              ),
              UIHelper.verticalSpace(20.h),
              Row(
                spacing: 10.w,
                mainAxisAlignment: MainAxisAlignment.start,

                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset(
                    Assets.icons.about1,
                    width: 20.w,
                    height: 20.h,
                    fit: BoxFit.none,
                  ),

                  Expanded(
                    child: Text(
                      style: TextFontStyle.textStyle15c101820NunitoSansw400,
                      'Ao carregar em concluir, a sua palavra-passe será alterada e voltará ao ecrã de Iniciar Sessão.',
                    ),
                  ),
                ],
              ),

              UIHelper.verticalSpace(20.h),

              CustomButton(
                buttonName: 'Concluir',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    otpVerifyRxObj
                        .otpVerifyRx(
                          nif: widget.nif,
                          verificationCode: _otpController.text.toString(),
                        )
                        .waitingForFutureWithoutBg()
                        .then((success) {
                          if (success) {
                            NavigationService.navigateToReplacement(
                              Routes.logInScreen,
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
