import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pafcosta/common_widgets/custom_button.dart';
import 'package:pafcosta/constants/text_font_style.dart';
import 'package:pafcosta/gen/colors.gen.dart';
import 'package:pafcosta/helpers/loading_helper.dart';

import '../../../networks/api_acess.dart';

class AnualVoteTileWidget extends StatelessWidget {
  final String image;
  final String name;
  final String desigination;
  final int votingId;
  final int voteUserId;
  const AnualVoteTileWidget({
    super.key,
    required this.image,
    required this.name,
    required this.desigination,
    required this.votingId,
    required this.voteUserId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
      margin: EdgeInsets.symmetric(vertical: 5.h),
      decoration: ShapeDecoration(
        color: AppColors.cFFFFFF,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        shadows: [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 13.r,
            offset: Offset(-3.w, 7.h),
          ),
        ],
      ),

      child: Row(
        spacing: 10.w,
        children: [
          //Image
          Container(
            width: 50.w,
            height: 50.h,
            decoration: ShapeDecoration(
              image: DecorationImage(
                image: NetworkImage(image),
                fit: BoxFit.cover,
              ),
              shape: OvalBorder(),
            ),
          ),

          Column(
            spacing: 5.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: TextFontStyle.textStyle15c101820NunitoW700),
              Text(
                desigination,
                style: TextFontStyle.textStyle13c101820NunitoW400,
              ),
            ],
          ),
          Spacer(),

          CustomButton(
            side: BorderSide.none,
            buttonName: 'Votar',
            onPressed: () {
              postVoteRxObj.postLoginRx(votingId: votingId, voteUserId: voteUserId).waitingForFutureWithoutBg();
            },
            width: 0.w,
            borderRadius: 15.r,
            color: AppColors.cF1C400,
            textStyle: TextFontStyle.textStyle16c101820NunitoW700,
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 25.w,
              vertical: 15.h,
            ),
          ),
        ],
      ),
    );
  }
}
