import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:flutter/material.dart';

PageDecoration pageDecoration() {
  return PageDecoration(
    titleTextStyle: TextStyle(
      fontSize: 22.sp,
      fontWeight: FontWeight.bold,
    ),
    bodyTextStyle: TextStyle(
      fontSize: 16.sp,
      color: Colors.grey,
    ),
    imagePadding: EdgeInsets.all(16.w),
  );
}
