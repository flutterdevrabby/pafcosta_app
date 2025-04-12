import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_appbar.dart';
import 'package:pafcosta/notifcation/widgets/notification_widget.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Notifications',
        automaticallyImplyLeading: true,
        actions: [],
      ),

      body: ListView.builder
      (
        
        itemCount: 3,
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        physics: BouncingScrollPhysics(),
        itemBuilder: (_, index){
          return Padding(
            padding:  EdgeInsets.symmetric(vertical: 10.h),
            child: NotificationWidget(
              title: 'Notification Title $index', subTitle: 'Notification SubTitle $index',    
            ),
          );
        },
      ),
    );
  }
}
