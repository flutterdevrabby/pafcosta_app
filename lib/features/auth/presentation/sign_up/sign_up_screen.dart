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
import 'package:pafcosta/helpers/loading_helper.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import 'package:provider/provider.dart';

import '../../../../common_widgets/custom_appbar.dart';
import '../../../../common_widgets/custom_button.dart';
import '../../../../common_widgets/custom_drop_down_widget.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/url_lunch.dart';
import '../../../../networks/api_acess.dart';
import '../../../../provider/sign_in_provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nifController = TextEditingController();
  final TextEditingController _anosController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool isChecked = false;

  void toogleCheckedUpdated() {
    setState(() {
      isChecked = !isChecked;
    });
  }

  // Store the selected title and id
  String? selectedCargoTitle;
  String? selectedCargoId;

  final List<Map<String, dynamic>> _cargoList = [
    {'id': 'job_001', 'title': 'Técnico'},
    {'id': 'job_002', 'title': 'Administrador'},
    {'id': 'job_003', 'title': 'Engenheiro'},
    {'id': 'job_004', 'title': 'Técnico de operacoes'},
  ];

  @override
  void initState() {
    super.initState();
    // Set default values from the first item
    if (_cargoList.isNotEmpty) {
      selectedCargoTitle = _cargoList[0]['title'];
      selectedCargoId = _cargoList[0]['id'];
    }

    //  jobPositionRxObj.jobPositionRx();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _nifController.dispose();
    _passwordController.dispose();
    _anosController.dispose();
    _confirmController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                prefixIcon: Assets.icons.profile,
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
                prefixIcon: Assets.icons.email,
              ),

              //Cargo na empresa
              UIHelper.verticalSpace(20.h),

              Text(
                'Cargo na empresa',
                style: TextFontStyle.textStyle15c000000NunitoSansSemiBoldw700,
              ),
              UIHelper.verticalSpace(10.h),

              CustomDropdown(
                items: _cargoList.map((e) => e['title'] as String).toList(),
                selectedItem: selectedCargoTitle,
                onChanged: (String? newValue) {
                  setState(() {
                    selectedCargoTitle = newValue;
                    // Find the corresponding id
                    selectedCargoId =
                        _cargoList.firstWhere(
                          (element) => element['title'] == newValue,
                          orElse: () => {'id': null},
                        )['id'];
                  });
                },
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

                  return null;
                },
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                controller: _anosController,
                hintText: '2 anos',
                prefixIcon: Assets.icons.calendarOutline,
                inputFormatters: [
                  // digit only
                  FilteringTextInputFormatter.digitsOnly,
                ],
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

              // COnfrim Password Conttroller
              Consumer<SignupProvider>(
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
                            recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    urlLaunch(
                                      'https://sandbox.iva.makeasy.pt/termos-condicoes',
                                      //'https://blogger.googleblog.com/',
                                    );
                                  },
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

                            recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    urlLaunch(
                                      'https://sandbox.iva.makeasy.pt/politica-privacidade',
                                      //   'https://blogger.googleblog.com/',
                                    );
                                  },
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
                  // Validate form fields first
                  if (_formKey.currentState!.validate()) {
                    if (!isChecked) {
                      // Show a message if the checkbox is not checked
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            style: TextFontStyle.textStyle14cFFFFFFInter700,
                            'You must agree to the Terms and Privacy Policy.',
                          ),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    postSignupRxObj
                        .postSignupRx(
                          name: _nameController.text.toString(),
                          email: _emailController.text.toString().trim(),
                          nif: _nifController.text.toString().trim(),
                          password: _passwordController.text.toString().trim(),
                          jobPositionId: selectedCargoId.toString().trim(),
                          yearsInCompany:
                              _anosController.text.toString().trim(),
                        )
                        .waitingForFutureWithoutBg()
                        .then((success) {
                          if (success) {
                            NavigationService.navigateToUntilReplacement(
                              Routes.logInScreen,
                            );

                            _formKey.currentState!.reset();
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
