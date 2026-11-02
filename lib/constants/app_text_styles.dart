import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'app_colors.dart';

/// Typography System for FlowStock
/// 
/// Scaled using Sizer (.sp) according to the recommended hierarchy:
/// - Small Captions:        8.sp – 10.sp   (Caption / Overline)
/// - Body Text:            11.sp – 13.sp   (Body Medium / Large)
/// - Subheadings:          14.sp – 16.sp   (Title Medium / Small)
/// - Headings:             18.sp – 22.sp   (Headline Small / Medium)
/// - Display / Large Titles: 24.sp – 30.sp (Display Small)
class AppTextStyles {
  AppTextStyles._();

  // Font Family
  static const String fontFamily = 'Inter';

  // ─── 1. Small Captions (8.sp – 10.sp) [Caption / Overline] ───────────────
  static double get fontSizeCaptionSmall => 12.sp;
  static double get fontSizeCaption => 12.sp;
  static double get fontSizeCaptionLarge => 13.sp;

  // ─── 2. Body Text (11.sp – 13.sp) [Body Medium / Large] ──────────────────
  static double get fontSizeBodySmall => 11.0.sp;
  static double get fontSizeBody => 11.8.sp;
  static double get fontSizeBodyLarge => 12.5.sp;
  static double get fontSizeBodyXl => 13.0.sp;

  // ─── 3. Subheadings (14.sp – 16.sp) [Title Medium / Small] ───────────────
  static double get fontSizeSubheadingSmall => 14.0.sp;
  static double get fontSizeSubheading => 15.0.sp;
  static double get fontSizeSubheadingLarge => 16.0.sp;

  // ─── 4. Headings (18.sp – 22.sp) [Headline Small / Medium] ───────────────
  static double get fontSizeHeadingSmall => 18.0.sp;
  static double get fontSizeHeading => 20.0.sp;
  static double get fontSizeHeadingLarge => 22.0.sp;

  // ─── 5. Display / Large Titles (24.sp – 30.sp) [Display Small] ───────────
  static double get fontSizeDisplaySmall => 24.0.sp;
  static double get fontSizeDisplay => 26.0.sp;
  static double get fontSizeDisplayLarge => 30.0.sp;

  // ─── Backwards-Compatible Size Aliases ───────────────────────────────────
  static double get fontSizeXs => fontSizeCaptionSmall; // 8.5.sp
  static double get fontSizeSm => fontSizeCaptionLarge; // 10.0.sp
  static double get fontSizeBase => fontSizeBody; // 11.8.sp
  static double get fontSizeLg => fontSizeBodyLarge; // 12.5.sp
  static double get fontSizeXl => fontSizeSubheading; // 15.0.sp
  static double get fontSize2Xl => fontSizeHeading; // 20.0.sp
  static double get fontSize22 => fontSizeHeadingLarge; // 22.0.sp

  // ─── Font Weights ────────────────────────────────────────────────────────
  static const FontWeight fontWeightRegular = FontWeight.w400;
  static const FontWeight fontWeightMedium = FontWeight.w500;
  static const FontWeight fontWeightSemiBold = FontWeight.w600;
  static const FontWeight fontWeightBold = FontWeight.w700;

  // ─── Headings (18.sp – 22.sp) ────────────────────────────────────────────
  static TextStyle get brandTitle => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeHeading,
        fontWeight: fontWeightBold,
        color: AppColors.textPrimary,
        letterSpacing: -0.5,
      );

  static TextStyle get screenTitle => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeHeading,
        fontWeight: fontWeightBold,
        color: AppColors.textPrimary,
        letterSpacing: -0.3,
        height: 1.25,
      );

  static TextStyle get homeBrandTitle => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeHeadingSmall,
        fontWeight: fontWeightBold,
        color: AppColors.stitchOnSurface,
        letterSpacing: -0.3,
      );

  static TextStyle get homeGreetingTitle => TextStyle(
        fontFamily: fontFamily,
        fontSize: 18.5.sp,
        fontWeight: fontWeightBold,
        color: AppColors.stitchOnSurface,
        height: 1.2,
      );

  // ─── Subheadings (14.sp – 16.sp) ─────────────────────────────────────────
  static TextStyle get logoutDialogTitle => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeSubheading,
        fontWeight: fontWeightBold,
        color: AppColors.textPrimary,
      );

  static TextStyle get homeCardHeader => TextStyle(
        fontFamily: fontFamily,
        fontSize: 14.5.sp,
        fontWeight: fontWeightSemiBold,
        color: AppColors.stitchOnSurface,
      );

  static TextStyle get homeSectionTitle => TextStyle(
        fontFamily: fontFamily,
        fontSize: 15.5.sp,
        fontWeight: fontWeightBold,
        color: AppColors.stitchOnSurface,
      );

  static TextStyle get homeTaskTitle => TextStyle(
        fontFamily: fontFamily,
        fontSize: 14.0.sp,
        fontWeight: fontWeightSemiBold,
        color: AppColors.stitchOnSurface,
      );

  static TextStyle get homeQuickAccessTitle => TextStyle(
        fontFamily: fontFamily,
        fontSize: 14.0.sp,
        fontWeight: fontWeightBold,
        color: AppColors.stitchOnSurface,
      );

  static TextStyle get homeStatValue => TextStyle(
        fontFamily: fontFamily,
        fontSize: 15.5.sp,
        fontWeight: fontWeightBold,
        color: AppColors.stitchOnSurface,
      );

  // ─── Body Text (11.sp – 13.sp) ───────────────────────────────────────────
  static TextStyle get screenSubtitle => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeBody,
        fontWeight: fontWeightRegular,
        color: AppColors.textMuted,
        height: 1.4,
      );

  static TextStyle get fieldLabel => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeBodyLarge,
        fontWeight: fontWeightSemiBold,
        color: AppColors.textHeading,
      );

  static TextStyle get fieldLabelAsterisk => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeBodyLarge,
        fontWeight: fontWeightBold,
        color: AppColors.error,
      );

  static TextStyle get inputText => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeBodyLarge,
        fontWeight: fontWeightRegular,
        color: AppColors.textPrimary,
      );

  static TextStyle get inputHint => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeBodyLarge,
        fontWeight: fontWeightRegular,
        color: AppColors.textPlaceholder,
      );

  static TextStyle get countryCode => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeBodyLarge,
        fontWeight: fontWeightSemiBold,
        color: AppColors.textHeading,
      );

  static TextStyle get flagEmoji => TextStyle(
        fontSize: fontSizeBodyLarge,
        height: 1.0,
      );

  static TextStyle get buttonText => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeBodyXl,
        fontWeight: fontWeightSemiBold,
        color: AppColors.textInverse,
      );

  static TextStyle get logoutButtonText => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeBodyXl,
        fontWeight: fontWeightSemiBold,
        color: AppColors.error,
      );

  static TextStyle get logoutDialogMessage => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeBodyLarge,
        fontWeight: fontWeightRegular,
        color: AppColors.textBody,
      );

  static TextStyle get footerPrompt => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeBodyLarge,
        fontWeight: fontWeightRegular,
        color: AppColors.textMuted,
      );

  static TextStyle get footerAction => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeBodyLarge,
        fontWeight: fontWeightSemiBold,
        color: AppColors.primary,
        decoration: TextDecoration.underline,
        decorationColor: AppColors.primary,
      );

  static TextStyle get alertTitleSuccess => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeBodyXl,
        fontWeight: fontWeightSemiBold,
        color: AppColors.successDark,
      );

  static TextStyle get alertTitleError => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeBodyXl,
        fontWeight: fontWeightSemiBold,
        color: AppColors.errorDark,
      );

  static TextStyle get homeGreetingSubtitle => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeBody,
        fontWeight: fontWeightRegular,
        color: AppColors.stitchOnSurfaceVariant,
        height: 1.3,
      );

  static TextStyle get homeTaskSubtitle => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeBodySmall,
        fontWeight: fontWeightRegular,
        color: AppColors.stitchOnSurfaceVariant,
        height: 1.3,
      );

  // ─── Small Captions (8.sp – 10.sp) ───────────────────────────────────────
  static TextStyle get brandBadge => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaption,
        fontWeight: fontWeightSemiBold,
        color: AppColors.brandBadgeText,
        letterSpacing: 0.5,
      );

  static TextStyle get brandSubtitle => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightMedium,
        color: AppColors.textMuted,
      );

  static TextStyle get badgeError => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightSemiBold,
        color: AppColors.error,
      );

  static TextStyle get fieldHint => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightRegular,
        color: AppColors.textMuted,
      );

  static TextStyle get countryIso => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightMedium,
        color: AppColors.textBody,
        letterSpacing: -0.2,
      );

  static TextStyle get strengthLabel => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightMedium,
        color: AppColors.textMuted,
      );

  static TextStyle get strengthStatusWeak => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightSemiBold,
        color: AppColors.strengthTextWeak,
      );

  static TextStyle get strengthStatusGood => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightSemiBold,
        color: AppColors.strengthTextGood,
      );

  static TextStyle get strengthStatusStrong => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightSemiBold,
        color: AppColors.strengthTextStrong,
      );

  static TextStyle get strengthCriteria => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightMedium,
        color: AppColors.textMuted,
      );

  static TextStyle get strengthCriteriaMet => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightMedium,
        color: AppColors.successDark,
      );

  static TextStyle get securityBadge => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightRegular,
        color: AppColors.textMuted,
      );

  static TextStyle get rememberDevice => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightMedium,
        color: AppColors.textHeading,
      );

  static TextStyle get forgotPassword => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightSemiBold,
        color: AppColors.primary,
      );

  static TextStyle get alertDescSuccess => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightRegular,
        color: AppColors.successDark,
      );

  static TextStyle get alertDescError => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightRegular,
        color: AppColors.errorDark,
      );

  static TextStyle get homeBrandBadge => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionSmall,
        fontWeight: fontWeightBold,
        color: AppColors.stitchPrimaryContainer,
        letterSpacing: 0.8,
      );

  static TextStyle get homeOperatorIdLabel => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionSmall,
        fontWeight: fontWeightSemiBold,
        color: AppColors.stitchOnSurfaceVariant,
      );

  static TextStyle get homeOperatorIdValue => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightBold,
        color: AppColors.stitchOnSurface,
        letterSpacing: 0.3,
      );

  static TextStyle get homeShiftBadge => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionLarge,
        fontWeight: fontWeightSemiBold,
        color: AppColors.stitchOnSurface,
      );

  static TextStyle get homeStatLabel => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionSmall,
        fontWeight: fontWeightMedium,
        color: AppColors.stitchOnSurfaceVariant,
      );

  static TextStyle get homeStatSubtextSecondary => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionSmall,
        fontWeight: fontWeightMedium,
        color: AppColors.stitchSecondary,
      );

  static TextStyle get homeStatSubtextPrimary => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionSmall,
        fontWeight: fontWeightSemiBold,
        color: AppColors.stitchPrimaryContainer,
      );

  static TextStyle get homeStatSubtextTertiary => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionSmall,
        fontWeight: fontWeightSemiBold,
        color: AppColors.stitchTertiary,
      );

  static TextStyle get homeSectionHeaderCaps => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaption,
        fontWeight: fontWeightBold,
        color: AppColors.stitchOnSurfaceVariant,
        letterSpacing: 0.8,
      );

  static TextStyle get homeTaskBadge => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaptionSmall,
        fontWeight: fontWeightSemiBold,
      );

  static TextStyle get homeQuickAccessSubtitle => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeCaption,
        fontWeight: fontWeightRegular,
        color: AppColors.stitchOnSurfaceVariant,
      );

  // ─── Display / Large Titles (24.sp – 30.sp) ──────────────────────────────
  static TextStyle get displaySmall => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeDisplaySmall,
        fontWeight: fontWeightBold,
        color: AppColors.textPrimary,
        letterSpacing: -0.5,
      );

  static TextStyle get displayMedium => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeDisplay,
        fontWeight: fontWeightBold,
        color: AppColors.textPrimary,
        letterSpacing: -0.5,
      );

  static TextStyle get displayLarge => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSizeDisplayLarge,
        fontWeight: fontWeightBold,
        color: AppColors.textPrimary,
        letterSpacing: -0.5,
      );
}
