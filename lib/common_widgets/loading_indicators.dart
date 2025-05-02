import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:lottie/lottie.dart';

import '../gen/assets.gen.dart';

Widget loadingIndicatorCircle({
  required BuildContext context,
  Color? color,
  double? size,
}) {
  const List<Color> rainbowColors = [
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.indigo,
    Colors.purple,
  ];

  return LoadingIndicator(
    indicatorType: Indicator.ballRotateChase,
    colors: rainbowColors,
    strokeWidth: 2.w,
  //  backgroundColor: Colors.black,
  ///  pathBackgroundColor: Colors.black,
  );
  /*
  return DotLottieLoader.fromAsset(Assets.lottie.waiting,
      frameBuilder: (BuildContext ctx, DotLottie? dotlottie) {
    if (dotlottie != null) {
      return Center(
        child: Container(
          child: Lottie.memory(dotlottie.animations.values.single,
              height: loaderSize, width: loaderSize),
        ),
      );
    } else {
      return Container();
    }
  }); */
}

Widget shimmer({
  String? name,
  required BuildContext context,
  Color? color,
  double? size,
}) {
  return Center(
    child: Container(
      child: Lottie.asset(
        name ?? Assets.lottie.hamburger,
        width: size,
        height: size,
      ),
    ),
  );
}
