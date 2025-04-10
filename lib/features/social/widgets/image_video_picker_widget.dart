import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<void> imageVideoPicker(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    builder:
        (context) => Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
          width: 1.sw,

          child: Row(
            spacing: 10.w,
            mainAxisAlignment: MainAxisAlignment.start,

            children: [Icon(Icons.browse_gallery), Text('Gallery')],
          ),
        ),
  );
}
