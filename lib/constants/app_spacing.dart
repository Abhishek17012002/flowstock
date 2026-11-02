import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class AppSpacing {
  AppSpacing._();

  // Raw spacing values
  static const double zero = 0.0;
  static double get s2 => 0.5.h;
  static double get s4 => 1.0.w;
  static double get s6 => 1.5.w;
  static double get s8 => 2.0.w;
  static double get s10 => 2.5.w;
  static double get s12 => 3.0.w;
  static double get s14 => 3.5.w;
  static double get s16 => 4.0.w;
  static double get s20 => 5.0.w;
  static double get s24 => 6.0.w;
  static double get s32 => 8.0.w;

  // Screen Padding
  static EdgeInsets get screenPadding => EdgeInsets.symmetric(
        horizontal: 4.w,
        vertical: 2.h,
      );
  static double get screenHorizontalPadding => 4.w;
  static double get screenBottomPadding => 3.h;

  // Card Padding
  static EdgeInsets get cardPadding => EdgeInsets.all(7.w);

  // Badge Padding
  static EdgeInsets get badgePadding => EdgeInsets.symmetric(
        horizontal: 2.w,
        vertical: 0.3.h,
      );

  // Country Pill Padding
  static EdgeInsets get countryPillPadding => EdgeInsets.only(
        left: 3.w,
        right: 2.5.w,
      );

  // Strength Box Padding
  static EdgeInsets get strengthBoxPadding => EdgeInsets.all(3.w);

  // Alert Banner Padding
  static EdgeInsets get alertBannerPadding => EdgeInsets.all(3.w);

  // Input Content Padding
  static EdgeInsets get inputContentPadding => EdgeInsets.symmetric(
        horizontal: 3.5.w,
        vertical: 1.5.h,
      );

  // Common SizedBox Heights
  static SizedBox get h2 => SizedBox(height: 0.3.h);
  static SizedBox get h4 => SizedBox(height: 0.5.h);
  static SizedBox get h6 => SizedBox(height: 0.8.h);
  static SizedBox get h8 => SizedBox(height: 1.0.h);
  static SizedBox get h12 => SizedBox(height: 1.5.h);
  static SizedBox get h16 => SizedBox(height: 2.0.h);
  static SizedBox get h20 => SizedBox(height: 2.5.h);
  static SizedBox get h24 => SizedBox(height: 3.0.h);

  // Common SizedBox Widths
  static SizedBox get w4 => SizedBox(width: 1.0.w);
  static SizedBox get w6 => SizedBox(width: 1.5.w);
  static SizedBox get w8 => SizedBox(width: 2.0.w);
  static SizedBox get w10 => SizedBox(width: 2.5.w);
  static SizedBox get w12 => SizedBox(width: 3.0.w);
  static SizedBox get w16 => SizedBox(width: 4.0.w);
}
