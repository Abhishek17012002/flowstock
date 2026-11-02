import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../constants/app_colors.dart';
import '../../../../constants/app_constants.dart';
import '../../../../constants/app_dimensions.dart';
import '../../../../constants/app_radius.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../home/view/home_screen.dart';
import '../controller/auth_controller.dart';
import 'registration_screen.dart';

class LoginScreen extends StatelessWidget {
  static const String router = AppConstants.loginRoute;
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Consumer<AuthController>(
          builder: (context, controller, _) {
            return Center(
              child: SingleChildScrollView(
                padding: AppSpacing.screenPadding,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: AppDimensions.cardMaxWidth,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _BrandHeader(),
                      AppSpacing.h16,
                      _MainCard(controller: controller),
                      AppSpacing.h16,
                      _HomePillIndicator(),
                      AppSpacing.h8,
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ─── Brand Header ───────────────────────────────────────────────────────────

class _BrandHeader extends StatelessWidget {
  const _BrandHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: AppDimensions.brandIconContainerSize,
          height: AppDimensions.brandIconContainerSize,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: AppRadius.brandIconRadius,
            boxShadow: [
              BoxShadow(
                color: AppColors.cardShadow,
                blurRadius: AppDimensions.brandIconShadowBlur,
                offset: const Offset(
                  AppSpacing.zero,
                  AppDimensions.brandIconShadowOffsetY,
                ),
              ),
            ],
          ),
          child: Icon(
            Icons.inventory_2_outlined,
            size: AppDimensions.brandIconSize,
            color: AppColors.white,
          ),
        ),
        AppSpacing.w12,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    AppConstants.appName,
                    style: AppTextStyles.brandTitle,
                  ),
                  AppSpacing.w8,
                  Container(
                    padding: AppSpacing.badgePadding,
                    decoration: BoxDecoration(
                      color: AppColors.brandBadgeBg,
                      borderRadius: AppRadius.badgeRadius,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: AppSpacing.s6,
                          height: AppSpacing.s6,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        AppSpacing.w4,
                        Text(
                          AppConstants.omsBadge,
                          style: AppTextStyles.brandBadge,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              AppSpacing.h4,
              Text(
                AppConstants.appTagline,
                style: AppTextStyles.brandSubtitle,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Main Card ──────────────────────────────────────────────────────────────

class _MainCard extends StatelessWidget {
  final AuthController controller;

  const _MainCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.cardRadius,
        border: Border.all(
          color: AppColors.cardBorder,
          width: AppDimensions.cardBorderWidth,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: AppDimensions.cardShadowBlur,
            offset: const Offset(
              AppSpacing.zero,
              AppDimensions.cardShadowOffsetY,
            ),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CardHeader(),
          AppSpacing.h20,
          _PhoneField(controller: controller),
          AppSpacing.h16,
          _PasswordField(controller: controller),
          AppSpacing.h12,
          _LoginOptions(controller: controller),
          AppSpacing.h16,
          if (controller.showBanner) ...[
            _ErrorBanner(
              title: controller.bannerTitle,
              desc: controller.bannerDesc,
            ),
            AppSpacing.h16,
          ],
          _LoginButton(controller: controller),
          AppSpacing.h16,
          _FooterRedirect(controller: controller),
          AppSpacing.h12,
          _SecurityFooter(),
        ],
      ),
    );
  }
}

// ─── Card Header ────────────────────────────────────────────────────────────

class _CardHeader extends StatelessWidget {
  const _CardHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppConstants.loginTitle,
          style: AppTextStyles.screenTitle,
        ),
        AppSpacing.h6,
        Text(
          AppConstants.loginSubtitle,
          style: AppTextStyles.screenSubtitle,
        ),
      ],
    );
  }
}

// ─── Phone Input ────────────────────────────────────────────────────────────

class _PhoneField extends StatelessWidget {
  final AuthController controller;

  const _PhoneField({required this.controller});

  @override
  Widget build(BuildContext context) {
    final hasError = controller.phoneError != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              AppConstants.phoneLabel,
              style: AppTextStyles.fieldLabel,
            ),
            if (hasError)
              Container(
                padding: AppSpacing.badgePadding,
                decoration: BoxDecoration(
                  color: AppColors.errorLight,
                  borderRadius: AppRadius.pillRadius,
                ),
                child: Text(
                  controller.phoneError!,
                  style: AppTextStyles.badgeError,
                ),
              ),
          ],
        ),
        AppSpacing.h6,
        Container(
          height: AppDimensions.inputFieldHeight,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.inputBackground,
            borderRadius: AppRadius.inputRadius,
            border: Border.all(
              color: hasError ? AppColors.error : AppColors.inputBorder,
              width: AppDimensions.inputBorderWidth,
            ),
          ),
          child: Row(
            children: [
              // Phone icon
              Padding(
                padding: EdgeInsets.only(left: AppSpacing.s12),
                child: Icon(
                  Icons.phone_outlined,
                  size: AppDimensions.inputIconSize,
                  color: AppColors.inputIcon,
                ),
              ),
              AppSpacing.w8,
              // Country pill
              Container(
                height: double.infinity,
                padding: AppSpacing.countryPillPadding,
                decoration: BoxDecoration(
                  color: AppColors.inputCountryBg,
                  border: Border(
                    right: BorderSide(
                      color: AppColors.inputCountryDivider,
                      width: AppDimensions.dividerThickness,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      AppConstants.defaultCountryFlag,
                      style: AppTextStyles.flagEmoji,
                    ),
                    AppSpacing.w4,
                    Text(
                      AppConstants.defaultCountryCode,
                      style: AppTextStyles.countryCode,
                    ),
                    Icon(
                      Icons.keyboard_arrow_down,
                      size: AppDimensions.inputSubIconSize,
                      color: AppColors.inputIcon,
                    ),
                  ],
                ),
              ),
              // Vertical divider
              Container(
                width: AppDimensions.verticalDividerWidth,
                height: AppDimensions.verticalDividerHeight,
                color: AppColors.inputCountryDivider,
              ),
              AppSpacing.w8,
              // Text field
              Expanded(
                child: TextField(
                  controller: controller.phoneController,
                  keyboardType: TextInputType.phone,
                  style: AppTextStyles.inputText,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    hintText: AppConstants.loginPhonePlaceholder,
                    hintStyle: AppTextStyles.inputHint,
                    contentPadding: AppSpacing.inputContentPadding,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Password Input ─────────────────────────────────────────────────────────

class _PasswordField extends StatelessWidget {
  final AuthController controller;

  const _PasswordField({required this.controller});

  @override
  Widget build(BuildContext context) {
    final hasError = controller.passwordError != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              AppConstants.passwordLabel,
              style: AppTextStyles.fieldLabel,
            ),
            if (hasError)
              Container(
                padding: AppSpacing.badgePadding,
                decoration: BoxDecoration(
                  color: AppColors.errorLight,
                  borderRadius: AppRadius.pillRadius,
                ),
                child: Text(
                  controller.passwordError!,
                  style: AppTextStyles.badgeError,
                ),
              ),
          ],
        ),
        AppSpacing.h6,
        Container(
          height: AppDimensions.inputFieldHeight,
          decoration: BoxDecoration(
            color: AppColors.inputBackground,
            borderRadius: AppRadius.inputRadius,
            border: Border.all(
              color: hasError ? AppColors.error : AppColors.inputBorder,
              width: AppDimensions.inputBorderWidth,
            ),
          ),
          child: Row(
            children: [
              AppSpacing.w12,
              Icon(
                Icons.lock_outline,
                size: AppDimensions.inputIconSize,
                color: AppColors.inputIcon,
              ),
              AppSpacing.w8,
              Expanded(
                child: TextField(
                  controller: controller.passwordController,
                  obscureText: !controller.isPasswordVisible,
                  style: AppTextStyles.inputText,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    hintText: AppConstants.loginPasswordPlaceholder,
                    hintStyle: AppTextStyles.inputHint,
                    contentPadding: AppSpacing.inputContentPadding,
                  ),
                ),
              ),
              IconButton(
                icon: Icon(
                  controller.isPasswordVisible
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: AppDimensions.inputIconSize,
                  color: AppColors.inputIcon,
                ),
                onPressed: controller.togglePasswordVisibility,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Login Options (Remember Device + Forgot Password) ──────────────────────

class _LoginOptions extends StatelessWidget {
  final AuthController controller;

  const _LoginOptions({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Remember Device checkbox
        Flexible(
          child: GestureDetector(
            onTap: controller.toggleRememberDevice,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: AppDimensions.checkboxSize,
                  height: AppDimensions.checkboxSize,
                  decoration: BoxDecoration(
                    color: controller.rememberDevice
                        ? AppColors.primary
                        : AppColors.inputCountryBg,
                    borderRadius: AppRadius.roundedXs,
                  ),
                  child: controller.rememberDevice
                      ? Icon(
                          Icons.check,
                          size: AppDimensions.checkboxIconSize,
                          color: AppColors.white,
                        )
                      : null,
                ),
                AppSpacing.w8,
                Flexible(
                  child: Text(
                    AppConstants.rememberDevice,
                    style: AppTextStyles.rememberDevice,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
        AppSpacing.w8,
        // Forgot Password
        GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(AppConstants.forgotPasswordMessage),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
          child: Text(
            AppConstants.forgotPassword,
            style: AppTextStyles.forgotPassword,
          ),
        ),
      ],
    );
  }
}

// ─── Error Banner ───────────────────────────────────────────────────────────

class _ErrorBanner extends StatelessWidget {
  final String title;
  final String desc;

  const _ErrorBanner({required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppSpacing.alertBannerPadding,
      decoration: BoxDecoration(
        color: AppColors.errorLight,
        borderRadius: AppRadius.alertRadius,
        border: Border.all(
          color: AppColors.errorBorder,
          width: AppDimensions.cardBorderWidth,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.error_outline,
            size: AppDimensions.inputIconSize,
            color: AppColors.error,
          ),
          AppSpacing.w8,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.alertTitleError),
                AppSpacing.h4,
                Text(desc, style: AppTextStyles.alertDescError),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Login Button ───────────────────────────────────────────────────────────

class _LoginButton extends StatelessWidget {
  final AuthController controller;

  const _LoginButton({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary,
      borderRadius: AppRadius.buttonRadius,
      child: InkWell(
        onTap: controller.isLoading
            ? null
            : () async {
                final success = await controller.login();
                if (success && context.mounted) {
                  context.go(HomeScreen.router);
                }
              },
        borderRadius: AppRadius.buttonRadius,
        child: Container(
          height: AppDimensions.buttonHeight,
          width: double.infinity,
          alignment: Alignment.center,
          child: controller.isLoading
              ? SizedBox(
                  width: AppDimensions.progressIndicatorSize,
                  height: AppDimensions.progressIndicatorSize,
                  child: const CircularProgressIndicator(
                    strokeWidth: AppDimensions.progressIndicatorStrokeWidth,
                    color: AppColors.white,
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppConstants.loginToStationButton,
                      style: AppTextStyles.buttonText,
                    ),
                    AppSpacing.w8,
                    Icon(
                      Icons.arrow_forward,
                      size: AppDimensions.buttonIconSize,
                      color: AppColors.white,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

// ─── Footer Redirect ────────────────────────────────────────────────────────

class _FooterRedirect extends StatelessWidget {
  final AuthController controller;

  const _FooterRedirect({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppConstants.noBadgePrompt,
          style: AppTextStyles.footerPrompt,
        ),
        AppSpacing.w4,
        GestureDetector(
          onTap: () => context.push(RegistrationScreen.router),
          child: Text(
            AppConstants.registerStation,
            style: AppTextStyles.footerAction,
          ),
        ),
      ],
    );
  }
}

// ─── Security Footer ────────────────────────────────────────────────────────

class _SecurityFooter extends StatelessWidget {
  const _SecurityFooter();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.verified_user,
          size: AppDimensions.securityBadgeIconSize,
          color: AppColors.success,
        ),
        AppSpacing.w6,
        Flexible(
          child: Text(
            AppConstants.enterpriseSecurityText,
            style: AppTextStyles.securityBadge,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

// ─── Home Pill ──────────────────────────────────────────────────────────────

class _HomePillIndicator extends StatelessWidget {
  const _HomePillIndicator();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppDimensions.homePillWidth,
      height: AppDimensions.homePillHeight,
      decoration: const BoxDecoration(
        color: AppColors.homePill,
        borderRadius: AppRadius.pillRadius,
      ),
    );
  }
}
