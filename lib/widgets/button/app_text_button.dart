import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextButton extends StatelessWidget {
  final String title;
  final void Function()? onPressed;
  final TextStyle? style;

  AppTextButton({Key? key, required this.title, this.onPressed, this.style})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: onPressed,
        child: Text(
          title,
          style: style ?? TextStyle(color: Color(0xFF2F434C), fontSize: 49.sp),
        ));
  }
}
