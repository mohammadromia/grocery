import 'package:flutter/material.dart';
import 'package:test_rightware/core/style/colors.dart';

TextStyle _baseStyle({
  double? size,
  Color? color,
  FontWeight? weight,
  double? height,
  TextDecoration? decoration,
  TextOverflow? overflow,
}) {
  return TextStyle(
    fontSize: size,
    color: color ?? AppColors.black,
    fontWeight: weight ?? FontWeight.normal,
    height: height,
    decoration: decoration,
    overflow: overflow,
  );
}

TextStyle largeStyle({Color? color, double? size, bool isBold = false}) {
  return _baseStyle(size: size ?? AppFontSize.xxl, color: color, weight: isBold ? FontWeight.bold : FontWeight.w500);
}

TextStyle titleStyle({Color? color, double? size, bool isBold = false}) {
  return _baseStyle(size: size ?? AppFontSize.xl, color: color, weight: isBold ? FontWeight.bold : FontWeight.w600);
}

TextStyle infoStyle({Color? color, double? size, bool isBold = false}) {
  return _baseStyle(
    size: size ?? AppFontSize.m,
    color: color ?? AppColors.grey,
    weight: isBold ? FontWeight.bold : FontWeight.w400,
  );
}

TextStyle labelStyle({Color? color, double? size, bool isBold = false, double? height, TextDecoration? decoration}) {
  return _baseStyle(
    size: size ?? AppFontSize.l,
    color: color,
    weight: isBold ? FontWeight.bold : FontWeight.w500,
    height: height,
    decoration: decoration,
  );
}

TextStyle smallTextStyle({Color? color, double? size, bool isBold = false, TextOverflow? overflow}) {
  return _baseStyle(
    size: size ?? AppFontSize.s,
    color: color ?? AppColors.grey,
    weight: isBold ? FontWeight.bold : FontWeight.w400,
    overflow: overflow,
  );
}

TextStyle subLabelStyle({Color? color, double? size, bool isBold = false, double? height}) {
  return _baseStyle(
    size: size ?? AppFontSize.s,
    color: color ?? AppColors.grey,
    weight: isBold ? FontWeight.bold : FontWeight.w500,
    height: height,
  );
}

abstract final class AppFontSize {
  static const double s = 10;
  static const double m = 14;
  static const double l = 16;
  static const double xl = 18;
  static const double xxl = 24;
}
