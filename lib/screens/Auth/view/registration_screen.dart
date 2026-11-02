import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../constants/app_colors.dart';
import '../../../../constants/app_constants.dart';
import '../../../../constants/app_dimensions.dart';
import '../../../../constants/app_radius.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../controller/registration_controller.dart';
import 'auth_screen.dart';

class RegistrationScreen extends StatelessWidget {
  static const String router = AppConstants.registrationRoute;

  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Consumer<RegistrationController>(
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
                    child: Text(
                      AppConstants.appVersion,
                      style: AppTextStyles.brandBadge,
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

class _MainCard extends StatelessWidget {
  final RegistrationController controller;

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
          _UserIdField(controller: controller),
          AppSpacing.h16,
          _FullNameField(controller: controller),
          AppSpacing.h16,
          _PhoneField(controller: controller),
          AppSpacing.h16,
          _PasswordField(controller: controller),
          AppSpacing.h16,
          if (controller.showBanner) ...[
            _AlertBanner(
              isSuccess: controller.isBannerSuccess,
              title: controller.bannerTitle,
              desc: controller.bannerDesc,
            ),
            AppSpacing.h16,
          ],
          _SubmitButton(controller: controller),
          AppSpacing.h16,
          _SecurityBadge(),
          AppSpacing.h12,
          _LoginRedirect(controller: controller),
        ],
      ),
    );
  }
}

class _CardHeader extends StatelessWidget {
  const _CardHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppConstants.createAccountTitle,
          style: AppTextStyles.screenTitle,
        ),
        AppSpacing.h6,
        Text(
          AppConstants.createAccountSubtitle,
          style: AppTextStyles.screenSubtitle,
        ),
      ],
    );
  }
}

class _UserIdField extends StatelessWidget {
  final RegistrationController controller;

  const _UserIdField({required this.controller});

  @override
  Widget build(BuildContext context) {
    final hasError = controller.userIdError != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            RichText(
              text: TextSpan(
                text: AppConstants.userIdLabel,
                style: AppTextStyles.fieldLabel,
                children: [
                  TextSpan(
                    text: AppConstants.requiredAsterisk,
                    style: AppTextStyles.fieldLabelAsterisk,
                  ),
                ],
              ),
            ),
            if (hasError)
              Container(
                padding: AppSpacing.badgePadding,
                decoration: BoxDecoration(
                  color: AppColors.errorLight,
                  borderRadius: AppRadius.pillRadius,
                ),
                child: Text(
                  controller.userIdError!,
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
                Icons.badge_outlined,
                size: AppDimensions.inputIconSize,
                color: AppColors.inputIcon,
              ),
              AppSpacing.w8,
              Expanded(
                child: TextField(
                  controller: controller.userIdController,
                  style: AppTextStyles.inputText,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    hintText: AppConstants.userIdPlaceholder,
                    hintStyle: AppTextStyles.inputHint,
                    contentPadding: AppSpacing.inputContentPadding,
                  ),
                ),
              ),
            ],
          ),
        ),
        AppSpacing.h6,
        Row(
          children: [
            Icon(
              Icons.info_outline,
              size: AppDimensions.infoIconSize,
              color: AppColors.inputIcon,
            ),
            AppSpacing.w4,
            Expanded(
              child: Text(
                AppConstants.userIdHint,
                style: AppTextStyles.fieldHint,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _FullNameField extends StatelessWidget {
  final RegistrationController controller;

  const _FullNameField({required this.controller});

  @override
  Widget build(BuildContext context) {
    final hasError = controller.fullNameError != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            RichText(
              text: TextSpan(
                text: AppConstants.fullNameLabel,
                style: AppTextStyles.fieldLabel,
                children: [
                  TextSpan(
                    text: AppConstants.requiredAsterisk,
                    style: AppTextStyles.fieldLabelAsterisk,
                  ),
                ],
              ),
            ),
            if (hasError)
              Container(
                padding: AppSpacing.badgePadding,
                decoration: BoxDecoration(
                  color: AppColors.errorLight,
                  borderRadius: AppRadius.pillRadius,
                ),
                child: Text(
                  controller.fullNameError!,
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
                Icons.person_outline,
                size: AppDimensions.inputIconSize,
                color: AppColors.inputIcon,
              ),
              AppSpacing.w8,
              Expanded(
                child: TextField(
                  controller: controller.fullNameController,
                  style: AppTextStyles.inputText,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    hintText: AppConstants.fullNamePlaceholder,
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

class _PhoneField extends StatelessWidget {
  final RegistrationController controller;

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
            RichText(
              text: TextSpan(
                text: AppConstants.phoneLabel,
                style: AppTextStyles.fieldLabel,
                children: [
                  TextSpan(
                    text: AppConstants.requiredAsterisk,
                    style: AppTextStyles.fieldLabelAsterisk,
                  ),
                ],
              ),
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
                      AppConstants.defaultCountryIso,
                      style: AppTextStyles.countryIso,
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
              AppSpacing.w8,
              Icon(
                Icons.call_outlined,
                size: AppDimensions.inputIconSize,
                color: AppColors.inputIcon,
              ),
              AppSpacing.w8,
              Expanded(
                child: TextField(
                  controller: controller.phoneController,
                  keyboardType: TextInputType.phone,
                  style: AppTextStyles.inputText,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    hintText: AppConstants.phonePlaceholder,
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

class _PasswordField extends StatelessWidget {
  final RegistrationController controller;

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
            RichText(
              text: TextSpan(
                text: AppConstants.passwordLabel,
                style: AppTextStyles.fieldLabel,
                children: [
                  TextSpan(
                    text: AppConstants.requiredAsterisk,
                    style: AppTextStyles.fieldLabelAsterisk,
                  ),
                ],
              ),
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
                    hintText: AppConstants.passwordPlaceholder,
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
        AppSpacing.h8,
        _PasswordStrengthBox(controller: controller),
      ],
    );
  }
}

class _PasswordStrengthBox extends StatelessWidget {
  final RegistrationController controller;

  const _PasswordStrengthBox({required this.controller});

  TextStyle _getStatusStyle(String label) {
    if (label == AppConstants.strengthStrong) {
      return AppTextStyles.strengthStatusStrong;
    }
    if (label == AppConstants.strengthGood) {
      return AppTextStyles.strengthStatusGood;
    }
    return AppTextStyles.strengthStatusWeak;
  }

  Color _getBarColor(int barIndex, int score) {
    if (score > barIndex) {
      return score == 4 ? AppColors.strengthBarStrong : AppColors.strengthBarFilled;
    }
    return AppColors.strengthBarEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.strengthBoxPadding,
      decoration: BoxDecoration(
        color: AppColors.strengthBoxBg,
        borderRadius: AppRadius.strengthBoxRadius,
        border: Border.all(
          color: AppColors.strengthBoxBorder,
          width: AppDimensions.cardBorderWidth,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppConstants.securityStrengthLabel,
                style: AppTextStyles.strengthLabel,
              ),
              Text(
                controller.strengthLabel,
                style: _getStatusStyle(controller.strengthLabel),
              ),
            ],
          ),
          AppSpacing.h8,
          Row(
            children: [
              Expanded(
                child: Container(
                  height: AppDimensions.strengthBarHeight,
                  decoration: BoxDecoration(
                    color: _getBarColor(0, controller.strengthScore),
                    borderRadius: AppRadius.pillRadius,
                  ),
                ),
              ),
              AppSpacing.w6,
              Expanded(
                child: Container(
                  height: AppDimensions.strengthBarHeight,
                  decoration: BoxDecoration(
                    color: _getBarColor(1, controller.strengthScore),
                    borderRadius: AppRadius.pillRadius,
                  ),
                ),
              ),
              AppSpacing.w6,
              Expanded(
                child: Container(
                  height: AppDimensions.strengthBarHeight,
                  decoration: BoxDecoration(
                    color: _getBarColor(2, controller.strengthScore),
                    borderRadius: AppRadius.pillRadius,
                  ),
                ),
              ),
              AppSpacing.w6,
              Expanded(
                child: Container(
                  height: AppDimensions.strengthBarHeight,
                  decoration: BoxDecoration(
                    color: _getBarColor(3, controller.strengthScore),
                    borderRadius: AppRadius.pillRadius,
                  ),
                ),
              ),
            ],
          ),
          AppSpacing.h8,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _CriteriaItem(
                isMet: controller.hasMinLength,
                label: AppConstants.criteriaMinLength,
              ),
              _CriteriaItem(
                isMet: controller.hasNumber,
                label: AppConstants.criteriaNumber,
              ),
              _CriteriaItem(
                isMet: controller.hasSymbol,
                label: AppConstants.criteriaSymbol,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CriteriaItem extends StatelessWidget {
  final bool isMet;
  final String label;

  const _CriteriaItem({
    required this.isMet,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          isMet ? Icons.check_circle : Icons.radio_button_unchecked,
          size: AppDimensions.criteriaIconSize,
          color: isMet ? AppColors.success : AppColors.inputIcon,
        ),
        AppSpacing.w4,
        Flexible(
          child: Text(
            label,
            style: isMet
                ? AppTextStyles.strengthCriteriaMet
                : AppTextStyles.strengthCriteria,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _AlertBanner extends StatelessWidget {
  final bool isSuccess;
  final String title;
  final String desc;

  const _AlertBanner({
    required this.isSuccess,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.alertBannerPadding,
      decoration: BoxDecoration(
        color: isSuccess ? AppColors.successLight : AppColors.errorLight,
        borderRadius: AppRadius.alertRadius,
        border: Border.all(
          color: isSuccess ? AppColors.successBorder : AppColors.errorBorder,
          width: AppDimensions.cardBorderWidth,
        ),
      ),
      child: Row(
        children: [
          Icon(
            isSuccess ? Icons.task_alt : Icons.error_outline,
            size: AppDimensions.buttonIconSize,
            color: isSuccess ? AppColors.success : AppColors.error,
          ),
          AppSpacing.w8,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: isSuccess
                      ? AppTextStyles.alertTitleSuccess
                      : AppTextStyles.alertTitleError,
                ),
                AppSpacing.h2,
                Text(
                  desc,
                  style: isSuccess
                      ? AppTextStyles.alertDescSuccess
                      : AppTextStyles.alertDescError,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SubmitButton extends StatelessWidget {
  final RegistrationController controller;

  const _SubmitButton({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary,
      borderRadius: AppRadius.buttonRadius,
      child: InkWell(
        onTap: controller.isLoading
            ? null
            : () async {
                final success = await controller.register();
                if (success && context.mounted) {
                  await Future.delayed(const Duration(seconds: 2));
                  if (context.mounted) {
                    context.go(LoginScreen.router);
                  }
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
                    Icon(
                      Icons.how_to_reg,
                      size: AppDimensions.buttonIconSize,
                      color: AppColors.white,
                    ),
                    AppSpacing.w8,
                    Text(
                      AppConstants.registerButton,
                      style: AppTextStyles.buttonText,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _SecurityBadge extends StatelessWidget {
  const _SecurityBadge();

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
            AppConstants.securityBadgeText,
            style: AppTextStyles.securityBadge,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class _LoginRedirect extends StatelessWidget {
  final RegistrationController controller;

  const _LoginRedirect({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppConstants.alreadyHaveAccount,
          style: AppTextStyles.footerPrompt,
        ),
        AppSpacing.w6,
        InkWell(
          onTap: () {
            controller.showLoginRoutingBanner();
            context.push(LoginScreen.router);
          },
          child: Text(
            AppConstants.loginButton,
            style: AppTextStyles.footerAction,
          ),
        ),
      ],
    );
  }
}

class _HomePillIndicator extends StatelessWidget {
  const _HomePillIndicator();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: AppDimensions.homePillWidth,
        height: AppDimensions.homePillHeight,
        decoration: BoxDecoration(
          color: AppColors.homePill,
          borderRadius: AppRadius.pillRadius,
        ),
      ),
    );
  }
}
