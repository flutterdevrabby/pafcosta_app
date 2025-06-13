import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/waiting_widget.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/features/home/data/rx_get/model/home_model.dart';
import 'package:pafcosta/helpers/di.dart';
import 'package:pafcosta/helpers/loading_helper.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_appbar.dart';
import '../../../common_widgets/custom_body_text_widget.dart';
import '../../common_widgets/custom_button.dart';
import '../../common_widgets/custom_cached_network_image.dart';
import '../../common_widgets/custom_drop_down_widget.dart';
import '../../common_widgets/custom_text_form_field.dart';
import '../../common_widgets/media_picker_widget.dart';
import '../../constants/app_constants.dart';
import '../../constants/validator.dart';
import '../../gen/assets.gen.dart';
import '../../gen/colors.gen.dart';
import '../../helpers/navigation_service.dart';
import '../../networks/api_acess.dart';
import '../../provider/edit_profile_provider.dart';
import '../home/widgets/custom_drawer_widget.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _anosController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();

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

    // This is Home screen and Edit Profile screen  is same apis
    homeRxObj.homeRx(userId: appData.read(kKeyUserId));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();

    _anosController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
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
        title: 'Editar Perfil',
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        physics: BouncingScrollPhysics(),
        child: Form(
          key: _formKey,
          child: StreamBuilder<HomeModel>(
            stream: homeRxObj.homeRxStream,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: WaitingWidget());
              } else if (!snapshot.hasData || snapshot.data?.data == null) {
                return Text('Profile Data Not Available');
              } else if (snapshot.hasError) {
                return Text('Something went wrong');
              } else if (snapshot.hasData) {
                HomeModel profileData = snapshot.data!;

                // Name Controller
                _nameController.text = profileData.data?.name.toString() ?? '';
                _emailController.text =
                    profileData.data?.email.toString() ?? '';

                _anosController.text =
                    profileData.data?.yearsInCompany?.toString() ?? '';

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Body Text
                    CustomBodyTextWidget(
                      titleText: 'Editar perfil',
                      subTitleText:
                          'Partilhe boas práticas, aprenda com os colegas e fique a par das iniciativas da empresa.',
                    ),

                    Align(
                      alignment: Alignment.center,
                      child: Consumer<EditProfileProvider>(
                        builder: (BuildContext context, provider, child) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(70.r),
                            child:
                                provider.selectedImage != null
                                    ? Image.file(
                                      provider.selectedImage!,
                                      height: 120.h,
                                      width: 120.w,
                                      fit: BoxFit.cover,
                                    )
                                    : CustomCachedNetworkImage(
                                      height: 120.h,
                                      width: 120.w,
                                      imageUrl: profileData.data?.avatar ?? '',
                                      fit: BoxFit.cover,
                                    ),
                          );
                        },
                      ),
                    ),
                    UIHelper.verticalSpace(10.h),
                    Consumer<EditProfileProvider>(
                      builder: (BuildContext context, provider, child) {
                        return Align(
                          alignment: Alignment.center,
                          child: InkWell(
                            onTap: () {
                              showModalBottomSheet(
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadiusDirectional.circular(20.r),
                                ),
                                context: context,
                                builder:
                                    (_) => MediaPickerWidget(
                                      onTap: (int index) {
                                        if (index == 0) {
                                          provider.openCamera();
                                        } else {
                                          provider.opengallery();
                                        }
                                      },
                                    ),
                              );
                            },
                            child: Text(
                              'Editar fotografia',
                              style: TextFontStyle.textStyle18c000000NunitoW700
                                  .copyWith(
                                    decoration: TextDecoration.underline,
                                  ),
                            ),
                          ),
                        );
                      },
                    ),

                    ///
                    ///
                    ///
                    UIHelper.verticalSpace(20.h),
                    Text(
                      'Nome',
                      style:
                          TextFontStyle
                              .textStyle15c000000NunitoSansSemiBoldw700,
                    ),

                    UIHelper.verticalSpace(10.h),
                    CustomTextFormField(
                      validator: nameValidator,
                      keyboardType: TextInputType.name,
                      textInputAction: TextInputAction.next,
                      controller:
                          _nameController..text = profileData.data?.name ?? '',
                      prefixIcon: Assets.icons.profile,
                    ),

                    //Email Field
                    UIHelper.verticalSpace(20.h),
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
                      prefixIcon: Assets.icons.email,
                    ),

                    //Cargo na empresa
                    UIHelper.verticalSpace(20.h),

                    Text(
                      'Cargo na empresa',
                      style:
                          TextFontStyle
                              .textStyle15c000000NunitoSansSemiBoldw700,
                    ),
                    UIHelper.verticalSpace(10.h),

                    CustomDropdown(
                      style: TextFontStyle
                          .textStyle15c000000NunitoSansSemiBoldw700
                          .copyWith(
                            color: AppColors.c101820,
                            fontWeight: FontWeight.w100,
                          ),
                      items:
                          _cargoList.map((e) => e['title'] as String).toList(),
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

                    //Anos na empresa
                    UIHelper.verticalSpace(20.h),
                    Text(
                      'Anos na empresa',
                      style:
                          TextFontStyle
                              .textStyle15c000000NunitoSansSemiBoldw700,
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
                      style:
                          TextFontStyle
                              .textStyle15c000000NunitoSansSemiBoldw700,
                    ),
                    UIHelper.verticalSpace(10.h),
                    Consumer<EditProfileProvider>(
                      builder: (context, provider, child) {
                        return CustomTextFormField(
                          obscureText: !provider.passwordVisible,
                          keyboardType: TextInputType.visiblePassword,
                          validator: passwordValidator,
                          textInputAction: TextInputAction.next,
                          controller: _passwordController,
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
                    Consumer<EditProfileProvider>(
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
                          controller: _confirmPasswordController,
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
                      buttonName: 'Guarder',
                      onPressed: () {
                        final userId = appData.read(kKeyUserId).toString();

                        final editProfileProvider =
                            Provider.of<EditProfileProvider>(
                              context,
                              listen: false,
                            );
                        log(
                          'Path: ${editProfileProvider.selectedImage!.path.split('/').last}',
                        );
                        if (_formKey.currentState!.validate()) {
                          postProfileRxObj
                              .postLoginRx(
                                userId: userId.toString(),
                                name: _nameController.text.toString(),
                                email: _emailController.text.toString(),
                                profileImage: editProfileProvider.selectedImage,
                                jobPositionId: selectedCargoId,
                                yearsInCompany: _anosController.text.toString(),
                                password: _passwordController.text.toString(),
                              )
                              .waitingForFutureWithoutBg()
                              .then((success) {
                                if (success) {
                                  // This is Home screen and Edit Profile screen  is same apis
                                  homeRxObj.homeRx(
                                    userId: appData.read(kKeyUserId),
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
                  ],
                );
              } else {
                return SizedBox.shrink();
              }
            },
          ),
        ),
      ),
    );
  }
}
