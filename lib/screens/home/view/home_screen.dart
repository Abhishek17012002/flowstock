import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../../app/widgets/bottom_navigation_bar.dart';
import '../../../../constants/app_colors.dart';
import '../../../../constants/app_constants.dart';
import '../../../../constants/app_dimensions.dart';
import '../../../../constants/app_text_styles.dart';
import '../../Auth/view/auth_screen.dart';
import '../../find items/view/find_items_screen.dart';
import '../controller/home_controller.dart';
import '../model/home_task_model.dart';

class HomeScreen extends StatelessWidget {
  static const String router = AppConstants.homeRoute;

  const HomeScreen({super.key});

  void _showLogoutDialog(BuildContext context, HomeController controller) {
    showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.stitchSurfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4.w),
        ),
        title: Text(
          AppConstants.logoutDialogTitle,
          style: AppTextStyles.logoutDialogTitle,
        ),
        content: Text(
          AppConstants.logoutDialogMessage,
          style: AppTextStyles.logoutDialogMessage,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              AppConstants.cancel,
              style: AppTextStyles.fieldHint,
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(2.w),
              ),
            ),
            onPressed: () async {
              Navigator.of(dialogContext).pop(true);
              final success = await controller.logout();
              if (success && context.mounted) {
                context.go(LoginScreen.router);
              }
            },
            child: Text(
              AppConstants.confirm,
              style: AppTextStyles.buttonText,
            ),
          ),
        ],
      ),
    );
  }

  void _showProfileModal(BuildContext context, HomeController controller) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (modalContext) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.stitchSurfaceContainerLowest,
            borderRadius: BorderRadius.vertical(top: Radius.circular(6.w)),
          ),
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.5.h),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 12.w,
                  height: 0.5.h,
                  decoration: BoxDecoration(
                    color: AppColors.stitchOutlineVariant,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                SizedBox(height: 2.0.h),
                CircleAvatar(
                  radius: 8.w,
                  backgroundColor: AppColors.stitchPrimary,
                  child: Icon(
                    Icons.person_rounded,
                    size: 8.w,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 1.2.h),
                Text(
                  controller.operatorName,
                  style: AppTextStyles.homeSectionTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 0.4.h),
                Text(
                  'Operator ID: ${controller.operatorId}',
                  style: AppTextStyles.homeStatLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 1.0.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.6.h),
                  decoration: BoxDecoration(
                    color: AppColors.stitchSurfaceContainerLow,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '${controller.shift} • FlowStock Node WH-8',
                    style: AppTextStyles.homeShiftBadge,
                  ),
                ),
                SizedBox(height: 2.5.h),
                ListTile(
                  leading: Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      color: AppColors.stitchSurfaceContainer,
                      borderRadius: BorderRadius.circular(2.w),
                    ),
                    child: const Icon(
                      Icons.badge_outlined,
                      color: AppColors.stitchPrimaryContainer,
                    ),
                  ),
                  title: const Text('Warehouse Station'),
                  subtitle: const Text('Zone 4 - Inbound & Sorting'),
                ),
                ListTile(
                  leading: Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      color: AppColors.errorLight,
                      borderRadius: BorderRadius.circular(2.w),
                    ),
                    child: const Icon(
                      Icons.logout_rounded,
                      color: AppColors.error,
                    ),
                  ),
                  title: Text(
                    AppConstants.logoutButton,
                    style: AppTextStyles.logoutButtonText,
                  ),
                  onTap: () {
                    Navigator.of(modalContext).pop();
                    _showLogoutDialog(context, controller);
                  },
                ),
                SizedBox(height: 1.5.h),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showNotificationSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (modalContext) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.stitchSurfaceContainerLowest,
            borderRadius: BorderRadius.vertical(top: Radius.circular(6.w)),
          ),
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.5.h),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 12.w,
                    height: 0.5.h,
                    decoration: BoxDecoration(
                      color: AppColors.stitchOutlineVariant,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'Warehouse Notifications',
                  style: AppTextStyles.homeSectionTitle,
                ),
                SizedBox(height: 1.5.h),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      color: AppColors.stitchSurfaceContainer,
                      borderRadius: BorderRadius.circular(2.w),
                    ),
                    child: const Icon(
                      Icons.check_circle_outline_rounded,
                      color: AppColors.stitchPrimaryContainer,
                    ),
                  ),
                  title: const Text('Shift A Schedule Active'),
                  subtitle: const Text('240 Racks synchronized with WMS Cloud.'),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      color: AppColors.stitchTertiaryFixed,
                      borderRadius: BorderRadius.circular(2.w),
                    ),
                    child: const Icon(
                      Icons.local_shipping_outlined,
                      color: AppColors.stitchTertiary,
                    ),
                  ),
                  title: const Text('New Inbound Shipment #WH-402'),
                  subtitle: const Text('1,420 items ready for sorting.'),
                ),
                SizedBox(height: 1.5.h),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showScannerSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (modalContext) {
        return Container(
          height: 60.h,
          decoration: BoxDecoration(
            color: AppColors.stitchInverseSurface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(6.w)),
          ),
          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.5.h),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 12.w,
                  height: 0.5.h,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'Optic Barcode & QR Scanner',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: AppTextStyles.fontSizeSubheadingSmall,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 0.8.h),
                Text(
                  'Align barcode inside viewfinder to scan item',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: AppTextStyles.fontSizeCaption,
                    color: AppColors.stitchInverseOnSurface,
                  ),
                ),
                SizedBox(height: 2.5.h),
                Container(
                  width: 50.w,
                  height: 50.w,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.stitchPrimaryContainer,
                      width: 2.5,
                    ),
                    borderRadius: BorderRadius.circular(4.w),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        Icons.qr_code_scanner_rounded,
                        size: 20.w,
                        color: AppColors.stitchTertiaryFixed,
                      ),
                      Positioned(
                        bottom: 1.5.h,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 3.w,
                            vertical: 0.4.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'Camera Active',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: AppTextStyles.fontSizeCaptionSmall,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 2.5.h),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.stitchPrimaryContainer,
                    minimumSize: Size(double.infinity, 5.5.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3.w),
                    ),
                  ),
                  onPressed: () => Navigator.of(modalContext).pop(),
                  icon: const Icon(Icons.close_rounded, color: Colors.white),
                  label: const Text(
                    'Close Scanner',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showTaskDetailSheet(BuildContext context, HomeTaskItem task) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (modalContext) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.stitchSurfaceContainerLowest,
            borderRadius: BorderRadius.vertical(top: Radius.circular(6.w)),
          ),
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.5.h),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 12.w,
                    height: 0.5.h,
                    decoration: BoxDecoration(
                      color: AppColors.stitchOutlineVariant,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                SizedBox(height: 2.h),
                Row(
                  children: [
                    Container(
                      width: 11.5.w,
                      height: 11.5.w,
                      decoration: BoxDecoration(
                        color: task.iconBackgroundColor,
                        borderRadius: BorderRadius.circular(3.w),
                      ),
                      child: Icon(
                        task.icon,
                        color: task.iconColor,
                        size: 5.8.w,
                      ),
                    ),
                    SizedBox(width: 3.5.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            task.title,
                            style: AppTextStyles.homeSectionTitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 0.3.h),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 2.w,
                              vertical: 0.3.h,
                            ),
                            decoration: BoxDecoration(
                              color: task.badgeBackgroundColor,
                              borderRadius: BorderRadius.circular(1.w),
                            ),
                            child: Text(
                              task.badge,
                              style: AppTextStyles.homeTaskBadge.copyWith(
                                color: task.badgeTextColor,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                Text(
                  task.description,
                  style: AppTextStyles.homeGreetingSubtitle,
                ),
                SizedBox(height: 2.5.h),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.stitchPrimaryContainer,
                    minimumSize: Size(double.infinity, 5.5.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3.w),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(modalContext).pop();
                    if (task.id == 'find_items') {
                      context.push(FindItemsScreen.router);
                    } else {
                      _showScannerSheet(context);
                    }
                  },
                  child: Text(
                    'Launch ${task.title}',
                    style: TextStyle(
                      fontFamily: AppTextStyles.fontFamily,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: AppTextStyles.fontSizeBodyXl,
                    ),
                  ),
                ),
                SizedBox(height: 1.h),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeController>(
      builder: (context, controller, _) {
        return Scaffold(
          backgroundColor: AppColors.stitchBackground,
          body: Stack(
            children: [
              // Scrollable Dashboard Content
              SafeArea(
                bottom: false,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top Fixed-style Header
                      _HomeHeader(
                        onNotificationTap: () => _showNotificationSheet(context),
                        onProfileTap: () => _showProfileModal(context, controller),
                      ),
                      SizedBox(height: 1.6.h),

                      // Operator Greeting Card
                      _OperatorGreetingCard(controller: controller),
                      SizedBox(height: 1.8.h),

                      // Rack Status Overview Bento
                      _RackStatusCard(controller: controller),
                      SizedBox(height: 2.2.h),

                      // Tasks Section
                      _TasksSection(
                        tasks: controller.tasks,
                        onTaskTap: (task) {
                          if (task.id == 'find_items') {
                            context.push(FindItemsScreen.router);
                          } else {
                            _showTaskDetailSheet(context, task);
                          }
                        },
                      ),
                      SizedBox(height: 2.2.h),

                      // Quick Access Section
                      _QuickAccessSection(
                        items: controller.quickAccessItems,
                        onItemTap: (item) {
                          if (item.id == 'scan_product') {
                            _showScannerSheet(context);
                          } else {
                            _showNotificationSheet(context);
                          }
                        },
                      ),

                      // Extra spacing so floating bottom navigation bar never obscures content
                      SizedBox(height: 16.0.h),
                    ],
                  ),
                ),
              ),

              // Floating Bottom Navigation Bar
              FlowStockBottomNavBar(
                onScanTap: () => _showScannerSheet(context),
                onProfileTap: () => _showProfileModal(context, controller),
              ),
            ],
          ),
        );
      },
    );
  }
}

// -------------------------------------------------------------
// Top Header Bar
// -------------------------------------------------------------
class _HomeHeader extends StatelessWidget {
  final VoidCallback onNotificationTap;
  final VoidCallback onProfileTap;

  const _HomeHeader({
    required this.onNotificationTap,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 0.8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left: App Logo & Title
          Expanded(
            child: Row(
              children: [
                Container(
                  width: AppDimensions.homeBrandLogoBoxSize,
                  height: AppDimensions.homeBrandLogoBoxSize,
                  decoration: BoxDecoration(
                    color: AppColors.stitchPrimaryContainer,
                    borderRadius: BorderRadius.circular(2.8.w),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x1F12345A),
                        blurRadius: 4,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.inventory_2_rounded,
                    size: AppDimensions.homeBrandLogoIconSize,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 3.0.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        AppConstants.appName,
                        style: AppTextStyles.homeBrandTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 0.3.h),
                      Text(
                        AppConstants.warehouseWms,
                        style: AppTextStyles.homeBrandBadge,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 2.w),

          // Right: Notifications & Profile
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: onNotificationTap,
                constraints: const BoxConstraints(),
                padding: EdgeInsets.all(2.2.w),
                splashRadius: 5.w,
                icon: Icon(
                  Icons.notifications_none_rounded,
                  size: 6.2.w,
                  color: AppColors.stitchOnSurfaceVariant,
                ),
              ),
              SizedBox(width: 1.5.w),
              GestureDetector(
                onTap: onProfileTap,
                child: CircleAvatar(
                  radius: 4.5.w,
                  backgroundColor: AppColors.stitchPrimary,
                  child: Icon(
                    Icons.person_rounded,
                    size: 5.0.w,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------
// Operator Greeting & Status Card
// -------------------------------------------------------------
class _OperatorGreetingCard extends StatelessWidget {
  final HomeController controller;

  const _OperatorGreetingCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.5.w),
      decoration: BoxDecoration(
        color: AppColors.stitchSurfaceContainerLowest,
        borderRadius: BorderRadius.circular(4.0.w),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${AppConstants.greetingTitle}\n${controller.operatorName}',
                      style: AppTextStyles.homeGreetingTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 0.6.h),
                    Text(
                      AppConstants.greetingReadyPrompt,
                      style: AppTextStyles.homeGreetingSubtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 2.w),
              // ID Pill
              Container(
                constraints: BoxConstraints(maxWidth: 32.w),
                padding: EdgeInsets.symmetric(horizontal: 2.8.w, vertical: 0.7.h),
                decoration: BoxDecoration(
                  color: AppColors.stitchSurfaceContainerLow,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('ID: ', style: AppTextStyles.homeOperatorIdLabel),
                    Flexible(
                      child: Text(
                        controller.operatorId,
                        style: AppTextStyles.homeOperatorIdValue,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 1.6.h),
          // Shift Indicator
          Container(
            padding: EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 0.7.h),
            decoration: BoxDecoration(
              color: AppColors.stitchSurfaceContainerLow,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 2.2.w,
                  height: 2.2.w,
                  decoration: const BoxDecoration(
                    color: AppColors.stitchTertiary,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 2.w),
                Text(
                  controller.shift,
                  style: AppTextStyles.homeShiftBadge,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------
// Rack Status Overview & Warehouse Status Card (Mini-Bento)
// -------------------------------------------------------------
class _RackStatusCard extends StatelessWidget {
  final HomeController controller;

  const _RackStatusCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.5.w),
      decoration: BoxDecoration(
        color: AppColors.stitchSurfaceContainerLowest,
        borderRadius: BorderRadius.circular(4.0.w),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              Icon(
                Icons.shelves,
                size: 5.5.w,
                color: AppColors.stitchPrimaryContainer,
              ),
              SizedBox(width: 2.2.w),
              Expanded(
                child: Text(
                  AppConstants.rackStatusOverview,
                  style: AppTextStyles.homeCardHeader,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 1.6.h),

          // 3-Column Rack Stat Boxes
          Row(
            children: [
              // Total Racks
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 2.2.w, vertical: 1.4.h),
                  decoration: BoxDecoration(
                    color: AppColors.stitchSurfaceContainerLow,
                    borderRadius: BorderRadius.circular(2.8.w),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        AppConstants.totalRacksLabel,
                        style: AppTextStyles.homeStatLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 0.5.h),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '${controller.totalRacks}',
                          style: AppTextStyles.homeStatValue,
                        ),
                      ),
                      SizedBox(height: 0.4.h),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppConstants.totalRacksCapacity,
                          style: AppTextStyles.homeStatSubtextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 2.w),

              // Assigned
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 2.0.w, vertical: 1.2.h),
                  decoration: BoxDecoration(
                    color: AppColors.stitchSurfaceContainerLow,
                    borderRadius: BorderRadius.circular(2.8.w),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                AppConstants.assignedLabel,
                                style: AppTextStyles.homeStatLabel,
                              ),
                            ),
                          ),
                          SizedBox(width: 1.w),
                          Container(
                            width: 1.6.w,
                            height: 1.6.w,
                            decoration: const BoxDecoration(
                              color: AppColors.stitchPrimaryContainer,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 0.5.h),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '${controller.assignedRacks}',
                          style: AppTextStyles.homeStatValue,
                        ),
                      ),
                      SizedBox(height: 0.4.h),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppConstants.assignedPercent,
                          style: AppTextStyles.homeStatSubtextPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 2.w),

              // Empty
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 2.0.w, vertical: 1.2.h),
                  decoration: BoxDecoration(
                    color: AppColors.stitchSurfaceContainerLow,
                    borderRadius: BorderRadius.circular(2.8.w),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                AppConstants.emptyLabel,
                                style: AppTextStyles.homeStatLabel,
                              ),
                            ),
                          ),
                          SizedBox(width: 1.w),
                          Container(
                            width: 1.6.w,
                            height: 1.6.w,
                            decoration: const BoxDecoration(
                              color: AppColors.stitchTertiary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 0.5.h),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '${controller.emptyRacks}',
                          style: AppTextStyles.homeStatValue,
                        ),
                      ),
                      SizedBox(height: 0.4.h),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppConstants.emptyStatus,
                          style: AppTextStyles.homeStatSubtextTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 1.6.h),

          // Split Progress Bar
          Container(
            height: AppDimensions.homeRackProgressBarHeight,
            width: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.stitchSurfaceContainerHigh,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: (controller.assignedRatio * 1000).toInt(),
                  child: Container(color: AppColors.stitchPrimaryContainer),
                ),
                Expanded(
                  flex: (controller.emptyRatio * 1000).toInt(),
                  child: Container(color: AppColors.stitchTertiary),
                ),
              ],
            ),
          ),
          SizedBox(height: 2.0.h),

          // Warehouse Status Sub-header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.trending_up_rounded,
                    size: 5.0.w,
                    color: AppColors.stitchOnSurfaceVariant,
                  ),
                  SizedBox(width: 1.6.w),
                  Text(
                    AppConstants.warehouseStatusHeader,
                    style: AppTextStyles.homeSectionHeaderCaps,
                  ),
                ],
              ),
              Text(
                AppConstants.dailyActivity,
                style: AppTextStyles.homeStatSubtextSecondary,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          SizedBox(height: 1.4.h),

          // 3-Column Warehouse Status Boxes
          Row(
            children: [
              // Current Items
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 2.0.w, vertical: 1.2.h),
                  decoration: BoxDecoration(
                    color: AppColors.stitchSurfaceContainerLow,
                    borderRadius: BorderRadius.circular(2.8.w),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.inventory_2_outlined,
                            size: 3.6.w,
                            color: AppColors.stitchPrimary,
                          ),
                          SizedBox(width: 1.w),
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                AppConstants.currentItemsLabel,
                                style: AppTextStyles.homeStatLabel,
                              ),
                            ),
                          ),
                          SizedBox(width: 0.8.w),
                          Container(
                            width: 1.6.w,
                            height: 1.6.w,
                            decoration: const BoxDecoration(
                              color: AppColors.stitchPrimary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 0.5.h),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          controller.currentItems,
                          style: AppTextStyles.homeStatValue,
                        ),
                      ),
                      SizedBox(height: 0.4.h),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppConstants.currentItemsStatus,
                          style: AppTextStyles.homeStatSubtextPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 2.w),

              // Items Received
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 2.0.w, vertical: 1.2.h),
                  decoration: BoxDecoration(
                    color: AppColors.stitchSurfaceContainerLow,
                    borderRadius: BorderRadius.circular(2.8.w),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.move_to_inbox_rounded,
                            size: 3.6.w,
                            color: AppColors.stitchPrimaryContainer,
                          ),
                          SizedBox(width: 1.w),
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                AppConstants.itemsReceivedLabel,
                                style: AppTextStyles.homeStatLabel,
                              ),
                            ),
                          ),
                          SizedBox(width: 0.8.w),
                          Container(
                            width: 1.6.w,
                            height: 1.6.w,
                            decoration: const BoxDecoration(
                              color: AppColors.stitchPrimaryContainer,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 0.5.h),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          controller.itemsReceived,
                          style: AppTextStyles.homeStatValue,
                        ),
                      ),
                      SizedBox(height: 0.4.h),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppConstants.itemsReceivedStatus,
                          style: AppTextStyles.homeStatSubtextPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 2.w),

              // Delivered
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 2.0.w, vertical: 1.2.h),
                  decoration: BoxDecoration(
                    color: AppColors.stitchSurfaceContainerLow,
                    borderRadius: BorderRadius.circular(2.8.w),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.local_shipping_outlined,
                            size: 3.6.w,
                            color: AppColors.stitchTertiary,
                          ),
                          SizedBox(width: 1.w),
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                AppConstants.deliveredLabel,
                                style: AppTextStyles.homeStatLabel,
                              ),
                            ),
                          ),
                          SizedBox(width: 0.8.w),
                          Container(
                            width: 1.6.w,
                            height: 1.6.w,
                            decoration: const BoxDecoration(
                              color: AppColors.stitchTertiary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 0.5.h),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          controller.itemsDelivered,
                          style: AppTextStyles.homeStatValue,
                        ),
                      ),
                      SizedBox(height: 0.4.h),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppConstants.deliveredStatus,
                          style: AppTextStyles.homeStatSubtextTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------
// Tasks Section
// -------------------------------------------------------------
class _TasksSection extends StatelessWidget {
  final List<HomeTaskItem> tasks;
  final ValueChanged<HomeTaskItem> onTaskTap;

  const _TasksSection({
    required this.tasks,
    required this.onTaskTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppConstants.tasksHeader,
          style: AppTextStyles.homeSectionTitle,
        ),
        SizedBox(height: 1.4.h),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: tasks.length,
          separatorBuilder: (_, __) => SizedBox(height: 1.4.h),
          itemBuilder: (context, index) {
            final task = tasks[index];
            return _TaskCard(
              task: task,
              onTap: () => onTaskTap(task),
            );
          },
        ),
      ],
    );
  }
}

class _TaskCard extends StatelessWidget {
  final HomeTaskItem task;
  final VoidCallback onTap;

  const _TaskCard({
    required this.task,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.stitchSurfaceContainerLowest,
      borderRadius: BorderRadius.circular(3.8.w),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(3.8.w),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 4.0.w, vertical: 1.8.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3.8.w),
            boxShadow: const [
              BoxShadow(
                color: Color(0x08000000),
                blurRadius: 6,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Row(
            children: [
              // Task Icon Container
              Container(
                width: AppDimensions.homeTaskIconBoxSize,
                height: AppDimensions.homeTaskIconBoxSize,
                decoration: BoxDecoration(
                  color: task.iconBackgroundColor,
                  borderRadius: BorderRadius.circular(3.2.w),
                ),
                child: Icon(
                  task.icon,
                  size: AppDimensions.homeTaskIconSize,
                  color: task.iconColor,
                ),
              ),
              SizedBox(width: 3.5.w),

              // Title, Badge, Description
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              task.title,
                              style: AppTextStyles.homeTaskTitle,
                            ),
                          ),
                        ),
                        SizedBox(width: 2.w),
                        Flexible(
                          flex: 0,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 2.0.w,
                              vertical: 0.35.h,
                            ),
                            decoration: BoxDecoration(
                              color: task.badgeBackgroundColor,
                              borderRadius: BorderRadius.circular(1.2.w),
                            ),
                            child: Text(
                              task.badge,
                              style: AppTextStyles.homeTaskBadge.copyWith(
                                color: task.badgeTextColor,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      task.description,
                      style: AppTextStyles.homeTaskSubtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 1.5.w),

              // Chevron Trailing
              Icon(
                Icons.chevron_right_rounded,
                size: 5.5.w,
                color: AppColors.stitchOutline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -------------------------------------------------------------
// Quick Access Section
// -------------------------------------------------------------
class _QuickAccessSection extends StatelessWidget {
  final List<HomeQuickAccessItem> items;
  final ValueChanged<HomeQuickAccessItem> onItemTap;

  const _QuickAccessSection({
    required this.items,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppConstants.quickAccessHeader,
          style: AppTextStyles.homeSectionHeaderCaps,
        ),
        SizedBox(height: 1.4.h),
        Row(
          children: [
            for (int i = 0; i < items.length; i++) ...[
              if (i > 0) SizedBox(width: 3.0.w),
              Expanded(
                child: _QuickAccessCard(
                  item: items[i],
                  onTap: () => onItemTap(items[i]),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _QuickAccessCard extends StatelessWidget {
  final HomeQuickAccessItem item;
  final VoidCallback onTap;

  const _QuickAccessCard({
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.stitchSurfaceContainerLowest,
      borderRadius: BorderRadius.circular(3.8.w),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(3.8.w),
        child: Container(
          padding: EdgeInsets.all(3.8.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3.8.w),
            boxShadow: const [
              BoxShadow(
                color: Color(0x08000000),
                blurRadius: 6,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: AppDimensions.homeQuickAccessIconBoxSize,
                    height: AppDimensions.homeQuickAccessIconBoxSize,
                    decoration: BoxDecoration(
                      color: item.iconBackgroundColor,
                      borderRadius: BorderRadius.circular(2.6.w),
                    ),
                    child: Icon(
                      item.icon,
                      size: AppDimensions.homeQuickAccessIconSize,
                      color: item.iconColor,
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 5.0.w,
                    color: AppColors.stitchOutline,
                  ),
                ],
              ),
              SizedBox(height: 1.5.h),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  item.title,
                  style: AppTextStyles.homeQuickAccessTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(height: 0.4.h),
              Text(
                item.subtitle,
                style: AppTextStyles.homeQuickAccessSubtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
