import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../res/app_colors.dart';

class AppElevatedButton extends StatelessWidget {
  final BorderRadiusGeometry? borderRadius;
  final double? width;
  final double? height;
  final Gradient? gradient;
  final VoidCallback? onPressed;
  final Widget? child;
  final String? text;
  final bool outLined;
  final double? fontSize;

  const AppElevatedButton(
      {Key? key,
      required this.onPressed,
      this.child,
      this.borderRadius,
      this.width,
      this.height,
      this.text,
      this.gradient,
      this.outLined = false,
      this.fontSize})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 270.w,
      //height: height ?? 50.h,
      decoration: BoxDecoration(
        borderRadius: borderRadius ?? BorderRadius.circular(5.r),
      ),
      child: CupertinoButton(
        onPressed: onPressed,
        color: AppColors.buttonColor,
        borderRadius: BorderRadius.all(Radius.circular(10.0.r)),
        child: Center(
          child: child ??
              FittedBox(
                fit: BoxFit.cover,
                child: Text(
                  text ?? '',
                  style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      height: 1),
                  textAlign: TextAlign.center,
                ),
              ),
        ),
      ),
    );
  }
}
