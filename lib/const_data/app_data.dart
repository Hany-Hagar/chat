// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

EdgeInsetsDirectional defaultAppBarPadding(BuildContext context) {
  return EdgeInsetsDirectional.only(
    top: MediaQuery.of(context).padding.top,
    start: 16.w,
    end: 16.w,
    bottom: 16.h,
  );
}

var defautlBoxShadow = [
  BoxShadow(
    color: Colors.black.withOpacity(0.1),
    blurRadius: 10,
    offset: const Offset(0, 5),
  ),
];
