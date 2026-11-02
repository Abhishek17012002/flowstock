import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_constants.dart';
import '../../../constants/app_text_styles.dart';
import '../../home/controller/home_controller.dart';
import '../../home/view/home_screen.dart';
import '../controller/finding_controller.dart';
import 'find_items_screen.dart';

class FindingSummaryScreen extends StatelessWidget {
  static const String router = AppConstants.findingSummaryRoute;
  const FindingSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<FindingController, HomeController>(
      builder: (context, controller, homeController, _) {
        final session = controller.currentSession;
        final total = controller.totalCount;
        final found = controller.foundCount;
        final pending = controller.remainingCount;
        final filteredItems = controller.filteredSummaryItems;

        return Scaffold(
          backgroundColor: AppColors.stitchSurface,
          appBar: AppBar(
            backgroundColor: AppColors.stitchSurface,
            elevation: 0,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back_rounded,
                color: AppColors.stitchOnSurface,
                size: 5.8.w,
              ),
              onPressed: () => context.pop(),
            ),
            title: Text(
              'Finding Task Summary',
              style: AppTextStyles.homeSectionTitle,
            ),
            actions: [
              IconButton(
                icon: Icon(
                  Icons.home_rounded,
                  color: AppColors.stitchPrimary,
                  size: 6.0.w,
                ),
                onPressed: () => context.go(HomeScreen.router),
              ),
            ],
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.2.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Overview Bento Card
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                      color: AppColors.stitchSurfaceContainerLowest,
                      borderRadius: BorderRadius.circular(4.w),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0A041B3C),
                          blurRadius: 10,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.inventory_2_rounded,
                              size: 5.2.w,
                              color: AppColors.stitchPrimary,
                            ),
                            SizedBox(width: 2.w),
                            Expanded(
                              child: Text(
                                session?.taskName ?? 'Finding Session',
                                style: AppTextStyles.homeSectionTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 1.2.h),

                        // Operator & Time Metadata
                        Container(
                          padding: EdgeInsets.all(3.w),
                          decoration: BoxDecoration(
                            color: AppColors.stitchSurfaceContainerLow,
                            borderRadius: BorderRadius.circular(2.5.w),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.badge_outlined,
                                        size: 4.2.w,
                                        color: AppColors.stitchOnSurfaceVariant,
                                      ),
                                      SizedBox(width: 1.5.w),
                                      Text(
                                        'Operator',
                                        style: TextStyle(
                                          fontFamily: AppTextStyles.fontFamily,
                                          fontSize: AppTextStyles.fontSizeCaptionSmall,
                                          color: AppColors.stitchOnSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    '${homeController.operatorId} (${homeController.operatorName})',
                                    style: TextStyle(
                                      fontFamily: AppTextStyles.fontFamily,
                                      fontSize: AppTextStyles.fontSizeCaptionLarge,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.stitchOnSurface,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 0.8.h),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.check_circle_outline_rounded,
                                        size: 4.2.w,
                                        color: AppColors.stitchTertiary,
                                      ),
                                      SizedBox(width: 1.5.w),
                                      Text(
                                        'Status',
                                        style: TextStyle(
                                          fontFamily: AppTextStyles.fontFamily,
                                          fontSize: AppTextStyles.fontSizeCaptionSmall,
                                          color: AppColors.stitchOnSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 2.w,
                                      vertical: 0.3.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: session?.isCompleted == true
                                          ? AppColors.stitchTertiary.withValues(alpha: 0.12)
                                          : AppColors.stitchPrimary.withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(1.w),
                                    ),
                                    child: Text(
                                      session?.status.toUpperCase() ?? 'ACTIVE',
                                      style: TextStyle(
                                        fontFamily: AppTextStyles.fontFamily,
                                        fontSize: AppTextStyles.fontSizeCaptionSmall,
                                        fontWeight: FontWeight.bold,
                                        color: session?.isCompleted == true
                                            ? AppColors.stitchTertiary
                                            : AppColors.stitchPrimary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 1.5.h),

                        // 3-Column Metrics
                        Row(
                          children: [
                            // Total
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 1.2.h),
                                decoration: BoxDecoration(
                                  color: AppColors.stitchSurfaceContainer,
                                  borderRadius: BorderRadius.circular(2.w),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      'Total',
                                      style: TextStyle(
                                        fontFamily: AppTextStyles.fontFamily,
                                        fontSize: AppTextStyles.fontSizeCaptionSmall,
                                        color: AppColors.stitchOnSurfaceVariant,
                                      ),
                                    ),
                                    SizedBox(height: 0.3.h),
                                    Text(
                                      '$total',
                                      style: AppTextStyles.homeGreetingTitle,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 2.w),

                            // Found
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 1.2.h),
                                decoration: BoxDecoration(
                                  color: AppColors.stitchTertiary.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(2.w),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      'Found',
                                      style: TextStyle(
                                        fontFamily: AppTextStyles.fontFamily,
                                        fontSize: AppTextStyles.fontSizeCaptionSmall,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.stitchTertiary,
                                      ),
                                    ),
                                    SizedBox(height: 0.3.h),
                                    Text(
                                      '$found',
                                      style: AppTextStyles.homeGreetingTitle.copyWith(
                                        color: AppColors.stitchTertiary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 2.w),

                            // Pending
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 1.2.h),
                                decoration: BoxDecoration(
                                  color: pending > 0
                                      ? AppColors.errorLight
                                      : AppColors.stitchSurfaceContainer,
                                  borderRadius: BorderRadius.circular(2.w),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      'Pending',
                                      style: TextStyle(
                                        fontFamily: AppTextStyles.fontFamily,
                                        fontSize: AppTextStyles.fontSizeCaptionSmall,
                                        fontWeight: FontWeight.bold,
                                        color: pending > 0
                                            ? AppColors.error
                                            : AppColors.stitchOnSurfaceVariant,
                                      ),
                                    ),
                                    SizedBox(height: 0.3.h),
                                    Text(
                                      '$pending',
                                      style: AppTextStyles.homeGreetingTitle.copyWith(
                                        color: pending > 0
                                            ? AppColors.error
                                            : AppColors.stitchOnSurface,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 1.5.h),

                        // Progress Bar
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Fulfillment Accuracy',
                              style: TextStyle(
                                fontFamily: AppTextStyles.fontFamily,
                                fontSize: AppTextStyles.fontSizeCaptionSmall,
                                color: AppColors.stitchOnSurfaceVariant,
                              ),
                            ),
                            Text(
                              '$found / $total SKUs (${controller.progressPercent}%)',
                              style: TextStyle(
                                fontFamily: AppTextStyles.fontFamily,
                                fontSize: AppTextStyles.fontSizeCaptionLarge,
                                fontWeight: FontWeight.bold,
                                color: AppColors.stitchTertiary,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 0.8.h),
                        Container(
                          height: 1.0.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.stitchSurfaceContainer,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: controller.progressRatio.clamp(0.0, 1.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.stitchTertiary,
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 2.h),

                  // Search Bar
                  Container(
                    height: 6.0.h,
                    padding: EdgeInsets.symmetric(horizontal: 3.5.w),
                    decoration: BoxDecoration(
                      color: AppColors.stitchSurfaceContainerLowest,
                      borderRadius: BorderRadius.circular(2.5.w),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0A041B3C),
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.search_rounded,
                          size: 5.2.w,
                          color: AppColors.stitchOnSurfaceVariant,
                        ),
                        SizedBox(width: 2.5.w),
                        Expanded(
                          child: TextField(
                            onChanged: controller.setSearchQuery,
                            style: TextStyle(
                              fontFamily: AppTextStyles.fontFamily,
                              fontSize: AppTextStyles.fontSizeBody,
                              color: AppColors.stitchOnSurface,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Search barcode or SKU...',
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
                  SizedBox(height: 1.4.h),

                  // Filter Pills Row
                  Row(
                    children: [
                      _FilterPill(
                        label: 'All ($total)',
                        isSelected: controller.summaryFilter == 'all',
                        onTap: () => controller.setSummaryFilter('all'),
                      ),
                      SizedBox(width: 2.w),
                      _FilterPill(
                        label: 'Found ($found)',
                        isSelected: controller.summaryFilter == 'found',
                        onTap: () => controller.setSummaryFilter('found'),
                      ),
                      SizedBox(width: 2.w),
                      _FilterPill(
                        label: 'Pending ($pending)',
                        isSelected: controller.summaryFilter == 'pending',
                        onTap: () => controller.setSummaryFilter('pending'),
                      ),
                    ],
                  ),
                  SizedBox(height: 1.8.h),

                  // Detailed Product Item Cards List
                  if (filteredItems.isEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 10.w,
                              color: AppColors.stitchOutline,
                            ),
                            SizedBox(height: 1.h),
                            Text(
                              'No items matching filter',
                              style: TextStyle(
                                fontFamily: AppTextStyles.fontFamily,
                                fontSize: AppTextStyles.fontSizeCaptionLarge,
                                color: AppColors.stitchOnSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredItems.length,
                      separatorBuilder: (_, index) => SizedBox(height: 1.2.h),
                      itemBuilder: (context, index) {
                        final item = filteredItems[index];
                        final isFound = item.isFound;

                        String timeStr = 'Pending scan';
                        if (item.foundAt != null) {
                          final h = item.foundAt!.hour.toString().padLeft(2, '0');
                          final m = item.foundAt!.minute.toString().padLeft(2, '0');
                          final s = item.foundAt!.second.toString().padLeft(2, '0');
                          timeStr = '$h:$m:$s';
                        }

                        return Container(
                          padding: EdgeInsets.all(3.5.w),
                          decoration: BoxDecoration(
                            color: AppColors.stitchSurfaceContainerLowest,
                            borderRadius: BorderRadius.circular(3.w),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x08041B3C),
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
                                  Text(
                                    item.productBarcode,
                                    style: TextStyle(
                                      fontFamily: AppTextStyles.fontFamily,
                                      fontSize: AppTextStyles.fontSizeSubheadingSmall,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.5,
                                      color: isFound
                                          ? AppColors.stitchPrimary
                                          : AppColors.stitchOnSurface,
                                    ),
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 2.2.w,
                                      vertical: 0.4.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isFound
                                          ? AppColors.stitchTertiary.withValues(alpha: 0.12)
                                          : AppColors.errorLight,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          isFound
                                              ? Icons.check_circle_rounded
                                              : Icons.warning_rounded,
                                          size: 3.5.w,
                                          color: isFound
                                              ? AppColors.stitchTertiary
                                              : AppColors.error,
                                        ),
                                        SizedBox(width: 1.w),
                                        Text(
                                          isFound ? 'Found' : 'Not Scanned',
                                          style: TextStyle(
                                            fontFamily: AppTextStyles.fontFamily,
                                            fontSize: AppTextStyles.fontSizeCaptionSmall,
                                            fontWeight: FontWeight.bold,
                                            color: isFound
                                                ? AppColors.stitchTertiary
                                                : AppColors.error,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 1.0.h),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.history_toggle_off_rounded,
                                        size: 3.8.w,
                                        color: AppColors.stitchOnSurfaceVariant,
                                      ),
                                      SizedBox(width: 1.5.w),
                                      Text(
                                        timeStr,
                                        style: TextStyle(
                                          fontFamily: AppTextStyles.fontFamily,
                                          fontSize: AppTextStyles.fontSizeCaptionSmall,
                                          color: AppColors.stitchOnSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (isFound)
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.verified_user_rounded,
                                          size: 3.8.w,
                                          color: AppColors.stitchSecondary,
                                        ),
                                        SizedBox(width: 1.w),
                                        Text(
                                          'Verified by ${item.foundBy ?? homeController.operatorId}',
                                          style: TextStyle(
                                            fontFamily: AppTextStyles.fontFamily,
                                            fontSize: AppTextStyles.fontSizeCaptionSmall,
                                            color: AppColors.stitchSecondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  SizedBox(height: 2.5.h),

                  // Reopen Task Button if unfound SKUs exist
                  if (pending > 0) ...[
                    SizedBox(
                      width: double.infinity,
                      height: 6.0.h,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.stitchPrimaryContainer,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(2.5.w),
                          ),
                        ),
                        onPressed: () {
                          controller.reopenTaskForPendingSKUs();
                          context.push(FindItemsScreen.router);
                        },
                        icon: Icon(Icons.sync_problem_rounded, size: 5.2.w),
                        label: Text(
                          'Re-open Task for Unfound SKUs ($pending)',
                          style: TextStyle(
                            fontFamily: AppTextStyles.fontFamily,
                            fontSize: AppTextStyles.fontSizeCaptionLarge,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 1.5.h),
                  ],

                  // Back To Home Button
                  SizedBox(
                    width: double.infinity,
                    height: 5.8.h,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.stitchOnSurface,
                        side: const BorderSide(color: AppColors.stitchOutlineVariant),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(2.5.w),
                        ),
                      ),
                      onPressed: () => context.go(HomeScreen.router),
                      icon: Icon(Icons.home_rounded, size: 5.2.w),
                      label: Text(
                        'BACK TO DASHBOARD',
                        style: TextStyle(
                          fontFamily: AppTextStyles.fontFamily,
                          fontSize: AppTextStyles.fontSizeCaptionLarge,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 2.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _FilterPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 0.8.h),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.stitchPrimaryContainer
              : AppColors.stitchSurfaceContainerLowest,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: isSelected ? Colors.transparent : AppColors.stitchOutlineVariant,
          ),
          boxShadow: isSelected
              ? const [
                  BoxShadow(
                    color: Color(0x1F1565D8),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: AppTextStyles.fontFamily,
            fontSize: AppTextStyles.fontSizeCaptionSmall,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            color: isSelected ? Colors.white : AppColors.stitchOnSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

