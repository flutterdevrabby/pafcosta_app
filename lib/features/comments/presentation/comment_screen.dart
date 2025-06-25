import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:pafcosta/common_widgets/custom_cached_network_image.dart';
import 'package:pafcosta/helpers/loading_helper.dart';

import '../../../common_widgets/custom_appbar.dart';
import '../../../common_widgets/custom_button.dart';
import '../../../common_widgets/custom_text_form_field.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/toast.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_acess.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../../social/data/model/get_comments_model.dart';

class CommentScreen extends StatefulWidget {
  final int id;
  const CommentScreen({super.key, required this.id});

  @override
  State<CommentScreen> createState() => _CommentScreenState();
}

class _CommentScreenState extends State<CommentScreen> {
  @override
  void initState() {
    super.initState();
    getCommentsRxObj.getCommentsRx(id: widget.id);
  }

  TextEditingController commentController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        automaticallyImplyLeading: true,
        title: 'Comentários',
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<CommentsModel>(
              stream: getCommentsRxObj.getCommentsRxStream,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.data == null ||
                    snapshot.data!.data == null ||
                    snapshot.data!.data!.isEmpty) {
                  return Center(child: Text('Este post ainda não tem comentários'));
                } else {
                  return ListView.separated(
                    padding: EdgeInsets.only(bottom: 10.h, top: 10.h),
                    itemCount: snapshot.data?.data?.length ?? 0,
                    separatorBuilder: (_, __) => SizedBox(height: 10.h),
                    itemBuilder: (_, index) {
                      var dataIndex = snapshot.data!.data![index];

                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 15.w),
                        padding: EdgeInsets.symmetric(
                          horizontal: 15.w,
                          vertical: 15.h,
                        ),
                        decoration: ShapeDecoration(
                          color: AppColors.cFFFFFF,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          shadows: [
                            BoxShadow(
                              color: Color(0x0C000000),
                              blurRadius: 13.r,
                              offset: Offset(-3.w, 7.h),
                            ),
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20.r),
                              child: CustomCachedNetworkImage(
                                width: 35.w,
                                height: 35.h,
                                imageUrl: dataIndex.author?.avatar ?? '',
                              ),
                            ),
                            UIHelper.horizontalSpace(10.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    dataIndex.author?.name ?? '',
                                    style:
                                        TextFontStyle
                                            .textStyle15c101820NunitoW700,
                                  ),
                                  UIHelper.verticalSpace(3.h),
                                  Text(
                                    dataIndex.author?.designation ?? '',
                                    style:
                                        TextFontStyle
                                            .textStyle13c101820NunitoSansW600,
                                  ),
                                  UIHelper.verticalSpace(7.h),
                                  Text(
                                    dataIndex.content ?? '',
                                    style:
                                        TextFontStyle
                                            .textStyle13c101820NunitoW400,
                                  ),
                                  UIHelper.verticalSpace(5.h),
                                  Text(
                                    DateFormat.Hm().format(
                                      dataIndex.createdAt!,
                                    ),
                                    style: TextFontStyle
                                        .textStyle13c101820NunitoW400
                                        .copyWith(
                                          color: AppColors.c8F9098,
                                          fontSize: 10.sp,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(10.w),
              child: CustomTextFormField(
                controller: commentController,
                focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 30.h,
                  horizontal: 20.w,
                ),
                textInputAction: TextInputAction.done,
                enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
                suffixIcon: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: CustomButton(
                    width: 0.w,
                    height: 0.h,
                    borderRadius: 15.r,
                    side: BorderSide.none,
                    color: AppColors.cF1C400,
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 10.h,
                    ),
                    buttonName: 'Enviar',
                    onPressed: () async {
                      if (commentController.text.isNotEmpty) {
                        postCommentRxObj
                            .postCommentRx(
                              id: widget.id.toString(),
                              content: commentController.text.toString(),
                            )
                            .waitingForFutureWithoutBg()
                            .then((success) {
                              ToastUtil.showShortToast(
                                title: 'Comentário enviado',
                                message: 'O comentário ficará disponível assim que aprovado',
                              );
                              NavigationService.goBack;
                            });
                      } else {
                        ToastUtil.showShortToast(
                          title: 'Atenção',
                          message: 'Adicione texto ao comentário',
                        );
                      }
                    },
                  ),
                ),
                fillColor: AppColors.cFFFFFF,
                filled: true,
                hintText: 'Escreva um comentário...',
                hintStyle: TextFontStyle.textStyle15cB4B6B4NunitoSansW400,
                border: OutlineInputBorder(borderSide: BorderSide.none),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
