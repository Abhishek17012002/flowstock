import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_constants.dart';
import '../../../constants/app_text_styles.dart';
import '../../home/controller/home_controller.dart';
import '../controller/finding_controller.dart';
import 'finding_scanner_screen.dart';

class FindItemsScreen extends StatelessWidget {
  static const String router = AppConstants.findItemsRoute;
  const FindItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<FindingController, HomeController>(
      builder: (context, controller, homeController, _) {
        return Scaffold(
          backgroundColor: AppColors.stitchSurface,
          appBar: _buildAppBar(context, controller, homeController),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Card 1: Task Initialization
                        _TaskInitializationCard(
                          controller: controller,
                          homeController: homeController,
                        ),
                        SizedBox(height: 1.8.h),

                        // Card 2: Add Items Module (Manual vs Bulk)
                        _AddItemsCard(controller: controller),
                        SizedBox(height: 1.8.h),

                        // Card 3: Added Items Queue
                        _ItemsQueueCard(controller: controller),
                        SizedBox(height: 2.h),
                      ],
                    ),
                  ),
                ),

                // Sticky Bottom Action Bar
                _BottomActionBar(controller: controller),
              ],
            ),
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    FindingController controller,
    HomeController homeController,
  ) {
    return AppBar(
      backgroundColor: AppColors.stitchSurface.withValues(alpha: 0.95),
      elevation: 0,
      scrolledUnderElevation: 1,
      centerTitle: false,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_rounded,
          color: AppColors.stitchOnSurface,
          size: 5.8.w,
        ),
        onPressed: () => context.pop(),
      ),
      title: Text(
        'Item Finding Locator',
        style: AppTextStyles.homeSectionTitle,
      ),
      actions: [
        if (controller.isSyncing)
          Padding(
            padding: EdgeInsets.only(right: 2.5.w),
            child: Center(
              child: SizedBox(
                width: 4.2.w,
                height: 4.2.w,
                child: const CircularProgressIndicator(
                  strokeWidth: 2.2,
                  color: AppColors.stitchPrimary,
                ),
              ),
            ),
          ),
        Padding(
          padding: EdgeInsets.only(right: 3.5.w),
          child: Row(
            children: [
              Container(
                width: 8.5.w,
                height: 8.5.w,
                decoration: const BoxDecoration(
                  color: AppColors.stitchPrimary,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.person_rounded,
                  color: Colors.white,
                  size: 5.0.w,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// -------------------------------------------------------------
// Card 1: Task Initialization Card
// -------------------------------------------------------------
class _TaskInitializationCard extends StatelessWidget {
  final FindingController controller;
  final HomeController homeController;

  const _TaskInitializationCard({
    required this.controller,
    required this.homeController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppColors.stitchSurfaceContainerLowest,
        borderRadius: BorderRadius.circular(3.5.w),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A041B3C),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Create Finding Task',
                style: AppTextStyles.homeSectionTitle,
              ),
              Container(
                padding: EdgeInsets.all(2.w),
                decoration: BoxDecoration(
                  color: AppColors.stitchSurfaceContainer,
                  borderRadius: BorderRadius.circular(2.w),
                ),
                child: Icon(
                  Icons.assignment_add,
                  color: AppColors.stitchPrimary,
                  size: 5.0.w,
                ),
              ),
            ],
          ),
          SizedBox(height: 1.5.h),

          // Operator & Station Info Pill
          Container(
            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.0.h),
            decoration: BoxDecoration(
              color: AppColors.stitchSurfaceContainerLow,
              borderRadius: BorderRadius.circular(2.2.w),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.badge_outlined,
                  size: 4.2.w,
                  color: AppColors.stitchOnSurfaceVariant,
                ),
                SizedBox(width: 2.w),
                Text(
                  'Station ${homeController.operatorId}',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: AppTextStyles.fontSizeCaptionLarge,
                    fontWeight: FontWeight.bold,
                    color: AppColors.stitchOnSurface,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 1.8.w),
                  child: Text(
                    '•',
                    style: TextStyle(
                      color: AppColors.stitchOutlineVariant,
                      fontSize: AppTextStyles.fontSizeCaptionLarge,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    '${homeController.operatorName} (Lead Scanner)',
                    style: TextStyle(
                      fontFamily: AppTextStyles.fontFamily,
                      fontSize: AppTextStyles.fontSizeCaptionSmall,
                      color: AppColors.stitchOnSurfaceVariant,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 1.8.h),

          // Task Name Input
          RichText(
            text: TextSpan(
              text: 'Task Name ',
              style: TextStyle(
                fontFamily: AppTextStyles.fontFamily,
                fontSize: AppTextStyles.fontSizeCaptionLarge,
                fontWeight: FontWeight.w600,
                color: AppColors.stitchOnSurface,
              ),
              children: const [
                TextSpan(
                  text: '*',
                  style: TextStyle(color: AppColors.error, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          SizedBox(height: 0.8.h),
          Container(
            height: 6.2.h,
            padding: EdgeInsets.symmetric(horizontal: 3.5.w),
            decoration: BoxDecoration(
              color: AppColors.stitchSurfaceContainerLowest,
              borderRadius: BorderRadius.circular(2.5.w),
              border: Border.all(
                color: AppColors.stitchOutlineVariant,
                width: 1.2,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.edit_note_rounded,
                  size: 5.5.w,
                  color: AppColors.stitchOnSurfaceVariant,
                ),
                SizedBox(width: 2.5.w),
                Expanded(
                  child: TextField(
                    controller: controller.taskNameController,
                    style: TextStyle(
                      fontFamily: AppTextStyles.fontFamily,
                      fontSize: AppTextStyles.fontSizeBody,
                      fontWeight: FontWeight.w500,
                      color: AppColors.stitchOnSurface,
                    ),
                    decoration: InputDecoration(
                      hintText: 'e.g. Aisle 4 B-Zone Missing SKUs',
                      hintStyle: TextStyle(
                        fontFamily: AppTextStyles.fontFamily,
                        fontSize: AppTextStyles.fontSizeBodySmall,
                        color: AppColors.stitchOutline,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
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
// Card 2: Add Items Card (Segmented Switcher: Manual vs Bulk)
// -------------------------------------------------------------
class _AddItemsCard extends StatelessWidget {
  final FindingController controller;

  const _AddItemsCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppColors.stitchSurfaceContainerLowest,
        borderRadius: BorderRadius.circular(3.5.w),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A041B3C),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Segmented Tab Switcher
          Container(
            padding: EdgeInsets.all(1.w),
            decoration: BoxDecoration(
              color: AppColors.stitchSurfaceContainerLow,
              borderRadius: BorderRadius.circular(2.5.w),
            ),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => controller.setTab(false),
                    borderRadius: BorderRadius.circular(2.w),
                    child: Container(
                      height: 5.0.h,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: !controller.isBulkTab
                            ? AppColors.stitchSurfaceContainerLowest
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(2.w),
                        boxShadow: !controller.isBulkTab
                            ? const [
                                BoxShadow(
                                  color: Color(0x0D000000),
                                  blurRadius: 4,
                                  offset: Offset(0, 1),
                                ),
                              ]
                            : null,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.dialpad_rounded,
                            size: 4.5.w,
                            color: !controller.isBulkTab
                                ? AppColors.stitchPrimary
                                : AppColors.stitchOnSurfaceVariant,
                          ),
                          SizedBox(width: 1.5.w),
                          Text(
                            'Manual Entry',
                            style: TextStyle(
                              fontFamily: AppTextStyles.fontFamily,
                              fontSize: AppTextStyles.fontSizeCaptionLarge,
                              fontWeight: FontWeight.bold,
                              color: !controller.isBulkTab
                                  ? AppColors.stitchPrimary
                                  : AppColors.stitchOnSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 1.w),
                Expanded(
                  child: InkWell(
                    onTap: () => controller.setTab(true),
                    borderRadius: BorderRadius.circular(2.w),
                    child: Container(
                      height: 5.0.h,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: controller.isBulkTab
                            ? AppColors.stitchSurfaceContainerLowest
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(2.w),
                        boxShadow: controller.isBulkTab
                            ? const [
                                BoxShadow(
                                  color: Color(0x0D000000),
                                  blurRadius: 4,
                                  offset: Offset(0, 1),
                                ),
                              ]
                            : null,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.playlist_add_rounded,
                            size: 4.8.w,
                            color: controller.isBulkTab
                                ? AppColors.stitchPrimary
                                : AppColors.stitchOnSurfaceVariant,
                          ),
                          SizedBox(width: 1.5.w),
                          Text(
                            'Bulk Entry',
                            style: TextStyle(
                              fontFamily: AppTextStyles.fontFamily,
                              fontSize: AppTextStyles.fontSizeCaptionLarge,
                              fontWeight: FontWeight.bold,
                              color: controller.isBulkTab
                                  ? AppColors.stitchPrimary
                                  : AppColors.stitchOnSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 1.8.h),

          // Error Banner if present
          if (controller.taskCreateError != null) ...[
            Container(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
              decoration: BoxDecoration(
                color: AppColors.errorLight,
                borderRadius: BorderRadius.circular(2.w),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: AppColors.error, size: 4.5.w),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: Text(
                      controller.taskCreateError!,
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontFamily,
                        fontSize: AppTextStyles.fontSizeCaptionSmall,
                        color: AppColors.error,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 1.5.h),
          ],

          // View Content depending on Tab
          if (!controller.isBulkTab)
            _ManualEntryView(controller: controller)
          else
            _BulkEntryView(controller: controller),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------
// Manual Entry View
// -------------------------------------------------------------
class _ManualEntryView extends StatelessWidget {
  final FindingController controller;

  const _ManualEntryView({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 6.2.h,
          padding: EdgeInsets.symmetric(horizontal: 3.5.w),
          decoration: BoxDecoration(
            color: AppColors.stitchSurfaceContainerLowest,
            borderRadius: BorderRadius.circular(2.5.w),
            border: Border.all(
              color: AppColors.stitchOutlineVariant,
              width: 1.2,
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.qr_code_scanner_rounded,
                size: 5.2.w,
                color: AppColors.stitchOnSurfaceVariant,
              ),
              SizedBox(width: 2.5.w),
              Expanded(
                child: TextField(
                  controller: controller.manualBarcodeController,
                  textCapitalization: TextCapitalization.characters,
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: AppTextStyles.fontSizeBody,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                    color: AppColors.stitchOnSurface,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Enter Barcode (e.g. PRD1006)',
                    hintStyle: TextStyle(
                      fontFamily: AppTextStyles.fontFamily,
                      fontSize: AppTextStyles.fontSizeBodySmall,
                      color: AppColors.stitchOutline,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                  ),
                  onSubmitted: (_) => controller.addManualBarcode(),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 1.5.h),
        SizedBox(
          width: double.infinity,
          height: 5.6.h,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.stitchSurfaceContainerHigh,
              foregroundColor: AppColors.stitchPrimary,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(2.5.w),
              ),
            ),
            onPressed: () => controller.addManualBarcode(),
            icon: Icon(Icons.add_circle_outline_rounded, size: 5.0.w),
            label: Text(
              'Add Item to Queue',
              style: TextStyle(
                fontFamily: AppTextStyles.fontFamily,
                fontSize: AppTextStyles.fontSizeCaptionLarge,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// -------------------------------------------------------------
// Bulk Entry View
// -------------------------------------------------------------
class _BulkEntryView extends StatelessWidget {
  final FindingController controller;

  const _BulkEntryView({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.2.h),
          decoration: BoxDecoration(
            color: AppColors.stitchSurfaceContainerLow,
            borderRadius: BorderRadius.circular(2.w),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_rounded, color: AppColors.stitchPrimary, size: 4.5.w),
              SizedBox(width: 2.w),
              Expanded(
                child: Text(
                  'Paste multiple product IDs (one per line). Dynamic storage supports continuous session queueing.',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: AppTextStyles.fontSizeCaptionSmall,
                    color: AppColors.stitchOnSurfaceVariant,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 1.2.h),
        Container(
          padding: EdgeInsets.all(3.w),
          decoration: BoxDecoration(
            color: AppColors.stitchSurfaceContainerLowest,
            borderRadius: BorderRadius.circular(2.5.w),
            border: Border.all(
              color: AppColors.stitchOutlineVariant,
              width: 1.2,
            ),
          ),
          child: TextField(
            controller: controller.bulkTextController,
            textCapitalization: TextCapitalization.characters,
            maxLines: 4,
            style: TextStyle(
              fontFamily: AppTextStyles.fontFamily,
              fontSize: AppTextStyles.fontSizeBodySmall,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
              color: AppColors.stitchOnSurface,
            ),
            decoration: InputDecoration(
              hintText: 'PRD1006\nPRD1007\nPRD1008',
              hintStyle: TextStyle(
                fontFamily: AppTextStyles.fontFamily,
                fontSize: AppTextStyles.fontSizeBodySmall,
                color: AppColors.stitchOutline,
              ),
              border: InputBorder.none,
              isDense: true,
            ),
          ),
        ),
        SizedBox(height: 1.0.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${controller.detectedBulkCount} items detected',
              style: TextStyle(
                fontFamily: AppTextStyles.fontFamily,
                fontSize: AppTextStyles.fontSizeCaptionSmall,
                color: AppColors.stitchOnSurfaceVariant,
              ),
            ),
            Row(
              children: [
                Icon(Icons.verified_rounded, size: 3.8.w, color: AppColors.stitchTertiary),
                SizedBox(width: 1.w),
                Text(
                  '${controller.duplicateBulkCount} duplicates filtered',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: AppTextStyles.fontSizeCaptionSmall,
                    fontWeight: FontWeight.bold,
                    color: AppColors.stitchTertiary,
                  ),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 1.5.h),
        SizedBox(
          width: double.infinity,
          height: 5.6.h,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.stitchPrimary,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(2.5.w),
              ),
            ),
            onPressed: () => controller.addBulkBarcodes(),
            icon: Icon(Icons.playlist_add_check_rounded, size: 5.2.w),
            label: Text(
              'Add All Items (${controller.detectedBulkCount})',
              style: TextStyle(
                fontFamily: AppTextStyles.fontFamily,
                fontSize: AppTextStyles.fontSizeCaptionLarge,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// -------------------------------------------------------------
// Card 3: Items Queue Card
// -------------------------------------------------------------
class _ItemsQueueCard extends StatelessWidget {
  final FindingController controller;

  const _ItemsQueueCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    final barcodes = controller.queuedBarcodes;

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppColors.stitchSurfaceContainerLowest,
        borderRadius: BorderRadius.circular(3.5.w),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A041B3C),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    'Items Added',
                    style: AppTextStyles.homeSectionTitle,
                  ),
                  SizedBox(width: 2.w),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 0.4.h),
                    decoration: BoxDecoration(
                      color: AppColors.stitchSurfaceContainerHighest,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${barcodes.length} Queued',
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontFamily,
                        fontSize: AppTextStyles.fontSizeCaptionSmall,
                        fontWeight: FontWeight.bold,
                        color: AppColors.stitchPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              if (barcodes.isNotEmpty)
                TextButton.icon(
                  onPressed: controller.isDeleting
                      ? null
                      : () => _showClearAllConfirmDialog(context, controller),
                  icon: controller.isDeleting
                      ? SizedBox(
                          width: 3.5.w,
                          height: 3.5.w,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.error,
                          ),
                        )
                      : Icon(Icons.delete_sweep_rounded, size: 4.5.w, color: AppColors.error),
                  label: Text(
                    controller.isDeleting ? 'Clearing Supabase...' : 'Clear All',
                    style: TextStyle(
                      fontFamily: AppTextStyles.fontFamily,
                      fontSize: AppTextStyles.fontSizeCaptionSmall,
                      fontWeight: FontWeight.bold,
                      color: AppColors.error,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 1.2.h),

          if (barcodes.isEmpty)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: Center(
                child: Column(
                  children: [
                    Container(
                      width: 14.w,
                      height: 14.w,
                      decoration: const BoxDecoration(
                        color: AppColors.stitchSurfaceContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.shelves,
                        size: 7.w,
                        color: AppColors.stitchOutline,
                      ),
                    ),
                    SizedBox(height: 1.2.h),
                    Text(
                      'Queue is currently empty',
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontFamily,
                        fontSize: AppTextStyles.fontSizeCaptionLarge,
                        fontWeight: FontWeight.bold,
                        color: AppColors.stitchOnSurface,
                      ),
                    ),
                    SizedBox(height: 0.4.h),
                    Text(
                      'Add missing product IDs via manual entry or bulk paste.',
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontFamily,
                        fontSize: AppTextStyles.fontSizeCaptionSmall,
                        color: AppColors.stitchOnSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          else ...[
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: barcodes.length,
              separatorBuilder: (_, index) => SizedBox(height: 1.0.h),
              itemBuilder: (context, index) {
                final barcode = barcodes[index];
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.2.h),
                  decoration: BoxDecoration(
                    color: AppColors.stitchSurfaceContainerLow,
                    borderRadius: BorderRadius.circular(2.5.w),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 9.w,
                        height: 9.w,
                        decoration: BoxDecoration(
                          color: AppColors.stitchSurfaceContainerHighest,
                          borderRadius: BorderRadius.circular(2.w),
                        ),
                        child: Icon(
                          Icons.inventory_2_outlined,
                          size: 4.8.w,
                          color: AppColors.stitchPrimary,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  barcode,
                                  style: TextStyle(
                                    fontFamily: AppTextStyles.fontFamily,
                                    fontSize: AppTextStyles.fontSizeCaptionLarge,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.5,
                                    color: AppColors.stitchOnSurface,
                                  ),
                                ),
                                SizedBox(width: 2.w),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 1.8.w,
                                    vertical: 0.2.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.stitchSurfaceContainerHighest,
                                    borderRadius: BorderRadius.circular(1.w),
                                  ),
                                  child: Text(
                                    'Pending',
                                    style: TextStyle(
                                      fontFamily: AppTextStyles.fontFamily,
                                      fontSize: AppTextStyles.fontSizeCaptionSmall,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.stitchOnSurface,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 0.3.h),
                            Row(
                              children: [
                                Container(
                                  width: 1.8.w,
                                  height: 1.8.w,
                                  decoration: const BoxDecoration(
                                    color: AppColors.stitchSecondary,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(width: 1.2.w),
                                Text(
                                  'Ready to scan',
                                  style: TextStyle(
                                    fontFamily: AppTextStyles.fontFamily,
                                    fontSize: AppTextStyles.fontSizeCaptionSmall,
                                    color: AppColors.stitchOnSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      controller.deletingBarcode == barcode
                          ? Padding(
                              padding: EdgeInsets.all(2.w),
                              child: SizedBox(
                                width: 4.5.w,
                                height: 4.5.w,
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.stitchOutline,
                                ),
                              ),
                            )
                          : IconButton(
                              icon: Icon(
                                Icons.delete_outline_rounded,
                                size: 5.2.w,
                                color: AppColors.stitchOutline,
                              ),
                              onPressed: () => controller.removeQueuedBarcode(barcode),
                            ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 1.2.h),
            Text(
              'Showing ${barcodes.length} of ${barcodes.length} items',
              style: TextStyle(
                fontFamily: AppTextStyles.fontFamily,
                fontSize: AppTextStyles.fontSizeCaptionSmall,
                color: AppColors.stitchOnSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showClearAllConfirmDialog(
    BuildContext context,
    FindingController controller,
  ) {
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: AppColors.stitchSurfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(3.5.w),
        ),
        title: Text(
          'Clear All Items?',
          style: TextStyle(
            fontFamily: AppTextStyles.fontFamily,
            fontSize: AppTextStyles.fontSizeSubheadingSmall,
            fontWeight: FontWeight.bold,
            color: AppColors.stitchOnSurface,
          ),
        ),
        content: Text(
          'This will remove all queued items and delete the active task session from Supabase.',
          style: TextStyle(
            fontFamily: AppTextStyles.fontFamily,
            fontSize: AppTextStyles.fontSizeBodySmall,
            color: AppColors.stitchOnSurfaceVariant,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: Text(
              'Cancel',
              style: TextStyle(
                fontFamily: AppTextStyles.fontFamily,
                fontSize: AppTextStyles.fontSizeCaptionLarge,
                color: AppColors.stitchOnSurfaceVariant,
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(2.w),
              ),
            ),
            onPressed: () {
              Navigator.of(dialogCtx).pop();
              controller.clearQueue();
            },
            child: Text(
              'Clear & Delete',
              style: TextStyle(
                fontFamily: AppTextStyles.fontFamily,
                fontSize: AppTextStyles.fontSizeCaptionLarge,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------
// Sticky Bottom Action Bar
// -------------------------------------------------------------
class _BottomActionBar extends StatelessWidget {
  final FindingController controller;

  const _BottomActionBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    final canStart = controller.queuedBarcodes.isNotEmpty && !controller.isLoading;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
      decoration: BoxDecoration(
        color: AppColors.stitchSurface.withValues(alpha: 0.95),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14041B3C),
            blurRadius: 12,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 6.2.h,
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: canStart ? AppColors.stitchPrimaryContainer : AppColors.stitchSurfaceContainer,
            foregroundColor: canStart ? Colors.white : AppColors.stitchOutline,
            elevation: canStart ? 2 : 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(3.w),
            ),
          ),
          onPressed: canStart
              ? () async {
                  final ok = await controller.startFindingSession();
                  if (ok && context.mounted) {
                    context.push(FindingScannerScreen.router);
                  }
                }
              : null,
          icon: controller.isLoading
              ? SizedBox(
                  width: 5.w,
                  height: 5.w,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: Colors.white,
                  ),
                )
              : Icon(Icons.qr_code_scanner_rounded, size: 6.w),
          label: Text(
            controller.isLoading ? 'INITIALIZING FINDING SESSION...' : 'START SCANNING',
            style: TextStyle(
              fontFamily: AppTextStyles.fontFamily,
              fontSize: AppTextStyles.fontSizeSubheadingSmall,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.8,
            ),
          ),
        ),
      ),
    );
  }
}
