import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class AppRadius {
  AppRadius._();

  // Raw Radius Values using sizer
  static double get r4 => 1.0.w;
  static double get r6 => 1.5.w;
  static double get r8 => 2.0.w;
  static double get r12 => 3.0.w;
  static double get r16 => 4.0.w;
  static const double rFull = 999.0;

  // BorderRadius objects
  static BorderRadius get roundedXs => BorderRadius.circular(r4);
  static BorderRadius get roundedSm => BorderRadius.circular(r6);
  static BorderRadius get roundedMd => BorderRadius.circular(r8);
  static BorderRadius get roundedLg => BorderRadius.circular(r12);
  static BorderRadius get roundedXl => BorderRadius.circular(r16);
  static const BorderRadius roundedFull =
      BorderRadius.all(Radius.circular(rFull));

  // Specific Component Radii
  static BorderRadius get brandIconRadius => roundedLg;
  static BorderRadius get cardRadius => roundedXl;
  static BorderRadius get inputRadius => roundedLg;
  static BorderRadius get strengthBoxRadius => roundedLg;
  static BorderRadius get buttonRadius => roundedLg;
  static BorderRadius get alertRadius => roundedLg;
  static BorderRadius get badgeRadius => roundedXs;
  static const BorderRadius pillRadius = roundedFull;
}
