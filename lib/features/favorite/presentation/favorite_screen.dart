import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/gen/assets.gen.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

import '../../../common_widgets/custom_appbar.dart';
import '../../../common_widgets/custom_body_text_widget.dart';
import '../../home/widgets/custom_drawer_widget.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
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

            GridView.builder(
              itemCount: 20,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (_, index) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15.r),
                          child: Image.asset(
                            Assets.images.userImage.path,
                            width: 200.w,
                            height: 110.h,
                            fit: BoxFit.cover,
                          ),
                        ),

                        Positioned(
                          right: 10.w,
                          bottom: 10.h,
                          child: SvgPicture.asset(
                            Assets.icons.checkedBookmark,
                            width: 20.w,
                            height: 20.h,
                            fit: BoxFit.none,
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(20.h),

                    Text('Hoje realizámos uma inspeção aos EPIs (...)'),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
