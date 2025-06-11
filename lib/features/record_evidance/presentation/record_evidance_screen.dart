import 'dart:developer';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_text_form_field.dart';
import 'package:pafcosta/constants/app_constants.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/helpers/di.dart';
import 'package:pafcosta/helpers/loading_helper.dart';
import 'package:pafcosta/helpers/toast.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';
import 'package:pafcosta/provider/record_evidance_media_provider.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_alert_dialog.dart';
import '../../../common_widgets/custom_appbar.dart';
import '../../../common_widgets/custom_button.dart';
import '../../../common_widgets/media_picker_widget.dart';
import '../../../common_widgets/media_progress.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../networks/api_acess.dart';
import '../../home/widgets/custom_drawer_widget.dart';

class RecordEvidanceScreen extends StatefulWidget {
  final String title;
  final int id;
  const RecordEvidanceScreen({
    super.key,
    required this.id,
    required this.title,
  });

  @override
  State<RecordEvidanceScreen> createState() => _RecordEvidanceScreenState();
}

class _RecordEvidanceScreenState extends State<RecordEvidanceScreen> {
  final TextEditingController _descripController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();

  bool isChecked = false;

  void toogleCheckedUpdated() {
    setState(() {
      isChecked = !isChecked;
    });
  }

  @override
  void initState() {
    super.initState();

    _titleController.text = widget.title;
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    log('title:${widget.title}');
    final provider = Provider.of<RecordEvidanceMediaProvider>(
      context,
      listen: false,
    );

    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        automaticallyImplyLeading: true,
        title: 'Registar Evidência',
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        physics: BouncingScrollPhysics(),
        child: Form(
          key: _formKey,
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
              Text(
                'Tarefas',
                style: TextFontStyle.textStyle15c101820NunitoW700,
              ),
              UIHelper.verticalSpace(10.h),

              // Drop Down Button
              /*  CustomDropdown(
                items: _dropDownItems,
                selectedItem: selectedItem,
                onChanged: (value) {
                  setState(() {
                    selectedItem = value;
                  });
                },
              ), */
              CustomTextFormField(
                readOnly: true,
                style: TextFontStyle.textStyle15cB4B6B4NunitoSansw400.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                controller: _titleController,
              ),

              UIHelper.verticalSpace(20.h),

              //Team name
              Text(
                'Nome da equipa',
                style: TextFontStyle.textStyle15c101820NunitoW700,
              ),
              UIHelper.verticalSpace(10.h),
              CustomTextFormField(
                hintText: 'Equipa a que pretence',
                hintStyle: TextFontStyle.textStyle15cB4B6B4NunitoSansw400,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Name is Required';
                  }
                  return null;
                },
                controller: _nameController,
              ),
              UIHelper.verticalSpace(20.h),
              //Brief description
              Text(
                'Breve descrição',
                style: TextFontStyle.textStyle15c101820NunitoW700,
              ),
              UIHelper.verticalSpace(10.h),
              CustomTextFormField(
                hintText: 'Breve descrição da situação que ocorreu',
                hintStyle: TextFontStyle.textStyle15cB4B6B4NunitoSansw400,
                controller: _descripController,
                maxLines: 4,
              ),

              UIHelper.verticalSpace(20.h),

              //Attachments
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
                      child: InkWell(
                        onTap: () async {
                          await showModalBottomSheet(
                            context: context,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15.r),
                                topRight: Radius.circular(15.r),
                              ),
                            ),
                            builder: (_) {
                              return MediaPickerWidget(
                                onTap: (int index) {
                                  if (index == 0) {
                                    provider.captureImage();
                                  } else if (index == 1) {
                                    provider.galleryImage();
                                  }
                                },
                              );
                            },
                          );
                        },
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
                              style:
                                  TextFontStyle
                                      .textStyle15cB4B6B4NunitoSansw400,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              UIHelper.verticalSpace(20.h),

              // Image view  When User will selected from Gallery or Camera in UI.
              Consumer<RecordEvidanceMediaProvider>(
                builder: (context, mediaProvider, child) {
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: mediaProvider.mediaList.length,
                    itemBuilder: (_, index) {
                      final mediaFile = mediaProvider.mediaList[index];
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: MediaProgressWidget(
                          icon:
                              mediaFile.fileExtension == 'mp4'
                                  ? Assets.icons.videoFile
                                  : Assets.icons.imageFile,
                          fileName: mediaFile.fileName,
                          fileSize:
                              '${mediaFile.sizeInMB.toStringAsFixed(1)} MB',
                          //progressPercentage: 100,
                          mediaPickerProvider: mediaProvider,
                          index: index,
                        ),
                      );
                    },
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
                buttonName: 'Enviar',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final filePaths =
                        provider.mediaList.map((media) => media.path).toList();

                    if (isChecked) {
                      postSubmitTaskModelObj
                          .postSubmitTaskRx(
                            userId: appData.read(kKeyUserId).toString(),
                            taskId: widget.id.toString(),
                            teamName: _titleController.text.toString(),
                            description: _descripController.text.toString(),
                            attachments: filePaths,
                          )
                          .waitingForFutureWithoutBg()
                          .then((success) {
                            if (success) {
                              showCustomDialog(
                                button1Action: () {
                                  NavigationService.navigateToWithArgs(
                                    Routes.navigationBarScreen,
                                    {"index": 0},
                                  );
                                },
                                button2Action: () {
                                  NavigationService.navigateToWithArgs(
                                    Routes.navigationBarScreen,
                                    {"index": 2},
                                  );
                                },
                                // ignore: use_build_context_synchronously
                                context: context,

                                titleAlign: TextAlign.center,
                                subTitleAlign: TextAlign.justify,
                                icon: Assets.icons.checkCircleGreenBg,
                                title: 'Evidência registada com sucesso!',
                                button1Text: 'Tarefas',
                                button2Text: 'Início',
                                titleTextStyle: TextFontStyle
                                    .textStyle24cF1C400NunitoW700
                                    .copyWith(
                                      color: AppColors.c28A745,
                                      fontSize: 20.sp,
                                    ),

                                subTitle:
                                    'A sua evidência foi enviada para validação. Após aprovação, ganhará os respetivos pontos conforme a tarefa registada. Obrigado por contribuir para a segurança!',
                              );
                            }
                          });

                      provider.cleanMediaAll();
                    } else {
                      ToastUtil.showShortToast(
                        title: 'Checkmark Check',
                        message: 'Please ensure all Terms and condition ',
                      );
                    }
                  }
                },
                color: AppColors.cF1C400,
                side: BorderSide.none,
                textStyle: TextFontStyle.textStyle16c101820Nunitow800,
                borderRadius: 14.r,
              ),
              UIHelper.verticalSpaceMedium,
            ],
          ),
        ),
      ),
    );
  }
}
