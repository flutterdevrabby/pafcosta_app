import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';
import 'package:pafcosta/helpers/ui_helpers.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../home/widgets/custom_drawer_widget.dart';
import '../../task/widgets/notification_badges.dart';

class EvolutionScreen extends StatefulWidget {
  const EvolutionScreen({super.key});

  @override
  State<EvolutionScreen> createState() => _EvolutionScreenState();
}

class _EvolutionScreenState extends State<EvolutionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(endDrawer: const CustomDrawerWidget(),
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
      ),);
  }
}
