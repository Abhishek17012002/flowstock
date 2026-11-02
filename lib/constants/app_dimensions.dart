import 'package:sizer/sizer.dart';

class AppDimensions {
  AppDimensions._();

  // Layout Constraints
  static double get cardMaxWidth => 92.w;

  // Component Sizes using sizer
  static double get brandIconContainerSize => 12.w;
  static double get brandIconSize => 6.5.w;

  static double get inputFieldHeight => 6.2.h;
  static double get inputIconSize => 5.w;
  static double get inputSubIconSize => 4.w;
  static double get infoIconSize => 3.8.w;

  static double get buttonHeight => 6.2.h;
  static double get buttonIconSize => 5.w;

  static double get securityBadgeIconSize => 4.w;
  static double get criteriaIconSize => 3.8.w;

  static double get strengthBarHeight => 0.7.h;

  static double get homePillWidth => 35.w;
  static double get homePillHeight => 0.5.h;

  static double get progressIndicatorSize => 5.w;
  static const double progressIndicatorStrokeWidth = 2.0;

  // Checkbox
  static const double checkboxSize = 20.0;
  static const double checkboxIconSize = 14.0;
  static const double checkboxStrokeWidth = 2.5;

  // Divider
  static const double verticalDividerHeight = 20.0;
  static const double verticalDividerWidth = 1.0;

  // Border & Stroke Widths
  static const double cardBorderWidth = 1.0;
  static const double inputBorderWidth = 1.0;
  static const double dividerThickness = 1.0;

  // Shadow Properties
  static const double cardShadowBlur = 4.0;
  static const double cardShadowOffsetY = 2.0;
  static const double brandIconShadowBlur = 2.0;
  static const double brandIconShadowOffsetY = 1.0;

  // Home Screen Stitch Dimensions
  static double get homeAppBarHeight => 7.0.h;
  static double get homeBrandLogoBoxSize => 10.0.w;
  static double get homeBrandLogoIconSize => 5.8.w;
  static double get homeTaskIconBoxSize => 12.5.w;
  static double get homeTaskIconSize => 6.2.w;
  static double get homeQuickAccessIconBoxSize => 10.0.w;
  static double get homeQuickAccessIconSize => 5.2.w;
  static double get homeBottomNavBarHeight => 8.0.h;
  static double get homeScanButtonOuterSize => 18.5.w;
  static double get homeScanButtonInnerSize => 14.0.w;
  static double get homeScanIconSize => 7.2.w;
  static double get homeNavIconSize => 6.8.w;
  static double get homeRackProgressBarHeight => 0.7.h;
}
