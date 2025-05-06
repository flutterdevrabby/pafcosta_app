import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_text_form_field.dart';
import '../../../common_widgets/media_picker_widget.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../provider/social_media_provider.dart';
import 'video_player_widget.dart';

class CreatePublicationWidget extends StatelessWidget {
  final TextEditingController inputController;
  const CreatePublicationWidget({super.key, required this.inputController});

  @override
  Widget build(BuildContext context) {
    final socialMediaProvider = Provider.of<SocialMediaProvider>(
      context,
      listen: false,
    );

    return Container(
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1.w, color: AppColors.c8F9098),
          borderRadius: BorderRadius.circular(15.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //
          CustomTextFormField(
            hintText: 'Escreva algo para partilhar com os seus colegas...',
            focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
            controller: inputController,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.done,
            border: OutlineInputBorder(borderSide: BorderSide.none),
            enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
            maxLines: 3,
          ),

          ///
          UIHelper.verticalSpace(10.h),

          Consumer<SocialMediaProvider>(
            builder: (context, provider, child) {
              double screenWidth = 1.sw;
              double itemWidth = 180.w;
              int crossAxisCount = screenWidth ~/ itemWidth;

              if (crossAxisCount == 0) crossAxisCount = 1;
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: provider.mediaList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 10.w,
                    mainAxisSpacing: 20.h,
                    childAspectRatio: itemWidth / 100.h,
                  ),
                  itemBuilder: (_, index) {
                    var data = provider.mediaList[index];
                    var fileExtension = data.path.split('.').last.toLowerCase();
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        fileExtension == 'mp4'
                            ? ClipRRect(
                              borderRadius: BorderRadius.circular(15.r),
                              child: VideoPlayerWidget(
                                fileVideoIndex: File(data.path),
                              ),
                            )
                            : ClipRRect(
                              borderRadius: BorderRadius.circular(15.r),
                              child: Image.file(
                                File(data.path),
                                fit: BoxFit.cover,
                                width: itemWidth,
                                height: 100.h,
                              ),
                            ),

                        //cros icon
                        Positioned(
                          right: -8.w,
                          top: -15.h,
                          child: InkWell(
                            child: Icon(Icons.cancel, color: AppColors.cFF0000),
                            onTap: () {
                              log('click me');
                              provider.cleanMedia(index);
                            },
                          ),

                          /* IconButton(
                            iconSize: 25.sp,
                            color: Colors.red,
                            onPressed: () {
                              provider.cleanMedia(index);
                            },
                            icon: Icon(Icons.cancel),
                          ), */
                        ),
                      ],
                    );
                  },
                ),
              );
            },
          ),

          UIHelper.verticalSpace(10.h),

          InkWell(
            onTap: () async {
              await showModalBottomSheet(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15.r),
                    topRight: Radius.circular(15.r),
                  ),
                ),
                context: context,
                builder: (_) {
                  return MediaPickerWidget(
                    onTap: (int index) {
                      if (index == 0) {
                        socialMediaProvider.captureImage();
                      } else if (index == 1) {
                        socialMediaProvider.galleryImage();
                      }
                    },
                  );
                },
              );
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SvgPicture.asset(
                    Assets.icons.fileImage,
                    width: 30.w,
                    height: 30.h,
                    fit: BoxFit.none,
                  ),
                  UIHelper.horizontalSpace(10.h),
                  Text(
                    'Adicione uma fotografia ou vídeo',
                    style: TextFontStyle.textStyle13c101820NunitoSansW600
                        .copyWith(decoration: TextDecoration.underline),
                  ),
                ],
              ),
            ),
          ),

          UIHelper.verticalSpace(10.h),
        ],
      ),
    );
  }
}
