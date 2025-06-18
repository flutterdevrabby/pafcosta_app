/* import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';
import 'package:pafcosta/features/notifcations/widgets/notification_widget.dart';

import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Notifications',
        leading: BackButton(
          color: AppColors.c000000,
          onPressed: () {
            NavigationService.navigateToWithArgs(Routes.navigationBarScreen, {
              "index": 2,
            });
          },
        ),
        actions: [],
      ),

      body: ListView.builder(
        itemCount: 3,
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        physics: BouncingScrollPhysics(),
        itemBuilder: (_, index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            child: NotificationWidget(
              title: 'Notification Title $index',
              subTitle: 'Notification SubTitle $index',
            ),
          );
        },
      ),
    );
  }
}
 */