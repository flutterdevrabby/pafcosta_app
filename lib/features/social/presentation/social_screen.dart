import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';
import '../../../common_widgets/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../../task/widgets/notification_badges.dart';
import '../widgets/tab_bar_widget.dart';

class SocialScreen extends StatefulWidget {
  const SocialScreen({super.key});

  @override
  State<SocialScreen> createState() => _SocialScreenState();
}

class _SocialScreenState extends State<SocialScreen> {
  final List<String> _tabList = ['Tudo', 'Empresa', 'Tendências'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawerWidget(),
      appBar: CustomAppBar(
        automaticallyImplyLeading: false,
        title: 'Rede Social R3E',
        backgroundColor: AppColors.cF1C400,
        style: TextFontStyle.textStyle18c000000Nunitow700,

        actions: [
          NotificationBadge(notificationCount: 3, onTap: () {}),
          UIHelper.horizontalSpace(5.w),
          Padding(
            padding: EdgeInsets.only(right: 10.w),
            child: Builder(
              builder:
                  (context) => IconButton(
                    icon: SvgPicture.asset(
                      Assets.icons.menuBar,
                      width: 25.w,
                      height: 25.h,
                      fit: BoxFit.none,
                      colorFilter: ColorFilter.mode(
                        AppColors.c000000,
                        BlendMode.srcIn,
                      ),
                    ),
                    onPressed: () {
                      Scaffold.of(context).openEndDrawer();
                    },
                  ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        physics: ClampingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            UIHelper.verticalSpace(10.h),
            Text('Social', style: TextFontStyle.textStyle24c101820NunitoW700),
            UIHelper.verticalSpace(5.h),
            Text(
              'Partilhe boas práticas, aprenda com os colegas e fique a par das iniciativas da empresa.',
              style: TextFontStyle.textStyle15c101820NunitoSansW400,
            ),
            UIHelper.verticalSpace(20.h),

            Text(
              'Criar publicação',
              style: TextFontStyle.textStyle15c101820NunitoW700,
            ),
            UIHelper.verticalSpace(10.h),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  side: BorderSide(width: 1.w, color: AppColors.c8F9098),
                  borderRadius: BorderRadius.circular(15.r),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Escreva algo para partilhar com os seus colegas...',
                    style: TextFontStyle.textStyle15c101820NunitoSansW400
                        .copyWith(color: AppColors.cB4B6B4),
                  ),
                  UIHelper.verticalSpace(10.h),

                  Row(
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
                ],
              ),
            ),
            UIHelper.verticalSpace(10.h),

            CustomButton(
              buttonName: 'Publicar',
              onPressed: () {},
              borderRadius: 15.r,
              side: BorderSide.none,
              color: AppColors.cF1C400,
              textStyle: TextFontStyle.textStyle16c101820NunitoW800,
            ),

            UIHelper.verticalSpace(30.h),

            Container(
              height: 60.h,
              width: 1.sw,
              padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
              decoration: ShapeDecoration(
                color: const Color.fromARGB(255, 77, 48, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.r),
                ),
              ),
              child: TabBarWidget(itemList: _tabList),
            ),
          ],
        ),
      ),
    );
  }
}
