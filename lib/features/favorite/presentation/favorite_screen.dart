import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_cached_network_image.dart';
import 'package:pafcosta/common_widgets/waiting_widget.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/helpers/loading_helper.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

import '../../../common_widgets/custom_appbar.dart';
import '../../../common_widgets/custom_body_text_widget.dart';
import '../../../constants/app_constants.dart';
import '../../../helpers/di.dart';
import '../../../networks/api_acess.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../data/models/favorite_model.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  void initState() {
    super.initState();
    getFavoriteRxObj.getFavoriteRx(userId: appData.read(kKeyUserId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(title: '', automaticallyImplyLeading: true),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Body Text
            CustomBodyTextWidget(titleText: 'Guardados', subTitleText: ''),

            UIHelper.verticalSpace(20.h),

            StreamBuilder<FavoriteModel>(
              stream: getFavoriteRxObj.getFavoriteRxStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return WaitingWidget();
                } else if (!snapshot.hasData || snapshot.data == null) {
                  return Center(
                    child: Text('Ainda não existem publicações guardadas'),
                  );
                } else if (snapshot.hasData) {
                  FavoriteModel? favoriteModel = snapshot.data;

                  if (favoriteModel?.data == null ||
                      favoriteModel!.data!.isEmpty) {
                    return SizedBox(
                      height:
                          MediaQuery.of(context).size.height *
                          0.5, // Adjust as needed
                      child: Center(
                        child: Text(
                          'Ainda não existem publicações guardadas',
                          style: TextStyle(
                            overflow: TextOverflow.ellipsis,
                            fontSize: 16.sp,

                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    );
                  }
                  return GridView.builder(
                    itemCount: favoriteModel.data?.length,
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemBuilder: (_, index) {
                      var data = favoriteModel.data?[index];

                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15.r),
                                child: CustomCachedNetworkImage(
                                  imageUrl: data?.image ?? '',
                                  width: 200.w,
                                  height: 110.h,
                                  fit: BoxFit.cover,
                                ),
                              ),

                              Positioned(
                                right: 10.w,
                                bottom: 10.h,
                                child: InkWell(
                                  onTap: () {
                                    log('${data!.postId!}');
                                    postFavoriteRxObj
                                        .postFavoriteRx(postId: data.postId!)
                                        .waitingForFutureWithoutBg()
                                        .then((sucess) {
                                          if (sucess) {
                                            getFavoriteRxObj.getFavoriteRx(
                                              userId: appData.read(kKeyUserId),
                                            );
                                          }
                                        });
                                  },
                                  child: SvgPicture.asset(
                                    Assets.icons.checkedBookmark,
                                    width: 20.w,
                                    height: 20.h,
                                    fit: BoxFit.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          UIHelper.verticalSpace(20.h),

                          Text('Hoje realizámos uma inspeção aos EPIs (...)'),
                        ],
                      );
                    },
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
