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
import 'finding_summary_screen.dart';

class FindingTaskCompletedScreen extends StatelessWidget {
  static const String router = AppConstants.findingCompletedRoute;
  const FindingTaskCompletedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<FindingController, HomeController>(
      builder: (context, controller, homeController, _) {
        final session = controller.currentSession;
        final total = controller.totalCount;
        final found = controller.foundCount;

        // Calculate session duration
        String timelineText = 'Today';
        if (session?.createdAt != null) {
          final start = session!.createdAt!;
          final end = session.completedAt ?? DateTime.now();
          final duration = end.difference(start);
          final mins = duration.inMinutes.clamp(1, 999);
          final startHour = start.hour.toString().padLeft(2, '0');
          final startMin = start.minute.toString().padLeft(2, '0');
          final endHour = end.hour.toString().padLeft(2, '0');
          final endMin = end.minute.toString().padLeft(2, '0');
          timelineText = '$startHour:$startMin → $endHour:$endMin (${mins}m)';
        }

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
              onPressed: () => context.go(HomeScreen.router),
            ),
            title: Text(
              'Item Finding Locator',
              style: AppTextStyles.homeSectionTitle,
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
              child: Column(
                children: [
                  // Celebration Hero Card
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.h),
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
                      children: [
                        // Verified Circular Success Badge
                        Container(
                          width: 18.w,
                          height: 18.w,
                          decoration: BoxDecoration(
                            color: AppColors.stitchTertiaryFixed.withValues(alpha: 0.35),
                            shape: BoxShape.circle,
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x2E007A4D),
                                blurRadius: 20,
                                spreadRadius: 4,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Container(
                              width: 13.w,
                              height: 13.w,
                              decoration: const BoxDecoration(
                                color: AppColors.stitchTertiaryContainer,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.check_circle_rounded,
                                color: Colors.white,
                                size: 8.5.w,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 2.h),

                        // Headline
                        Text(
                          'FINDING TASK COMPLETED!',
                          style: TextStyle(
                            fontFamily: AppTextStyles.fontFamily,
                            fontSize: AppTextStyles.fontSizeHeadingSmall,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                            color: AppColors.stitchOnSurface,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 0.8.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Text(
                            'All queued missing items have been successfully located and verified in warehouse racks.',
                            style: TextStyle(
                              fontFamily: AppTextStyles.fontFamily,
                              fontSize: AppTextStyles.fontSizeCaptionLarge,
                              color: AppColors.stitchOnSurfaceVariant,
                              height: 1.35,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        SizedBox(height: 2.h),

                        // 100% Audit Reconciled Ribbon
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 0.8.h),
                          decoration: BoxDecoration(
                            color: AppColors.stitchTertiaryFixed.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.verified_rounded,
                                size: 4.5.w,
                                color: AppColors.stitchTertiary,
                              ),
                              SizedBox(width: 1.5.w),
                              Text(
                                '100% AUDIT RECONCILED',
                                style: TextStyle(
                                  fontFamily: AppTextStyles.fontFamily,
                                  fontSize: AppTextStyles.fontSizeCaptionSmall,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.6,
                                  color: AppColors.stitchTertiary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 2.h),

                  // Performance Summary Card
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
                        Text(
                          'SESSION IDENTIFIER',
                          style: TextStyle(
                            fontFamily: AppTextStyles.fontFamily,
                            fontSize: AppTextStyles.fontSizeCaptionSmall,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.8,
                            color: AppColors.stitchOnSurfaceVariant,
                          ),
                        ),
                        SizedBox(height: 0.3.h),
                        Text(
                          session?.taskName ?? 'Finding Task',
                          style: AppTextStyles.homeSectionTitle,
                        ),
                        SizedBox(height: 1.5.h),

                        // Metrics Stat Bento
                        Row(
                          children: [
                            // Total
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.5.h),
                                decoration: BoxDecoration(
                                  color: AppColors.stitchSurfaceContainerLow,
                                  borderRadius: BorderRadius.circular(2.5.w),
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
                                    SizedBox(height: 0.4.h),
                                    Text(
                                      '$total',
                                      style: AppTextStyles.homeGreetingTitle,
                                    ),
                                    SizedBox(height: 0.2.h),
                                    Text(
                                      'Items',
                                      style: TextStyle(
                                        fontFamily: AppTextStyles.fontFamily,
                                        fontSize: AppTextStyles.fontSizeCaptionSmall,
                                        color: AppColors.stitchOnSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 2.w),

                            // Located
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.5.h),
                                decoration: BoxDecoration(
                                  color: AppColors.stitchTertiaryFixed.withValues(alpha: 0.25),
                                  borderRadius: BorderRadius.circular(2.5.w),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      'Located',
                                      style: TextStyle(
                                        fontFamily: AppTextStyles.fontFamily,
                                        fontSize: AppTextStyles.fontSizeCaptionSmall,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.stitchTertiary,
                                      ),
                                    ),
                                    SizedBox(height: 0.4.h),
                                    Text(
                                      '$found',
                                      style: AppTextStyles.homeGreetingTitle.copyWith(
                                        color: AppColors.stitchTertiary,
                                      ),
                                    ),
                                    SizedBox(height: 0.2.h),
                                    Text(
                                      'Verified',
                                      style: TextStyle(
                                        fontFamily: AppTextStyles.fontFamily,
                                        fontSize: AppTextStyles.fontSizeCaptionSmall,
                                        color: AppColors.stitchTertiary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 2.w),

                            // Remaining
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.5.h),
                                decoration: BoxDecoration(
                                  color: AppColors.stitchSurfaceContainer,
                                  borderRadius: BorderRadius.circular(2.5.w),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      'Remaining',
                                      style: TextStyle(
                                        fontFamily: AppTextStyles.fontFamily,
                                        fontSize: AppTextStyles.fontSizeCaptionSmall,
                                        color: AppColors.stitchOnSurfaceVariant,
                                      ),
                                    ),
                                    SizedBox(height: 0.4.h),
                                    Text(
                                      '${controller.remainingCount}',
                                      style: AppTextStyles.homeGreetingTitle.copyWith(
                                        color: AppColors.stitchTertiary,
                                      ),
                                    ),
                                    SizedBox(height: 0.2.h),
                                    Text(
                                      'Pending',
                                      style: TextStyle(
                                        fontFamily: AppTextStyles.fontFamily,
                                        fontSize: AppTextStyles.fontSizeCaptionSmall,
                                        color: AppColors.stitchOnSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 1.8.h),

                        // Operational Details List
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.2.h),
                          decoration: BoxDecoration(
                            color: AppColors.stitchSurfaceContainerLow,
                            borderRadius: BorderRadius.circular(2.5.w),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.schedule_rounded,
                                    size: 4.5.w,
                                    color: AppColors.stitchOnSurfaceVariant,
                                  ),
                                  SizedBox(width: 2.w),
                                  Text(
                                    'Session Timeline',
                                    style: TextStyle(
                                      fontFamily: AppTextStyles.fontFamily,
                                      fontSize: AppTextStyles.fontSizeCaptionSmall,
                                      color: AppColors.stitchOnSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                timelineText,
                                style: TextStyle(
                                  fontFamily: AppTextStyles.fontFamily,
                                  fontSize: AppTextStyles.fontSizeCaptionLarge,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.stitchOnSurface,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 1.h),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.2.h),
                          decoration: BoxDecoration(
                            color: AppColors.stitchSurfaceContainerLow,
                            borderRadius: BorderRadius.circular(2.5.w),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.badge_outlined,
                                    size: 4.5.w,
                                    color: AppColors.stitchOnSurfaceVariant,
                                  ),
                                  SizedBox(width: 2.w),
                                  Text(
                                    'Fulfillment Operator',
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
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 3.h),

                  // Call To Action Buttons
                  SizedBox(
                    width: double.infinity,
                    height: 6.2.h,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.stitchPrimaryContainer,
                        foregroundColor: Colors.white,
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(3.w),
                        ),
                      ),
                      onPressed: () {
                        context.push(FindingSummaryScreen.router);
                      },
                      icon: Icon(Icons.analytics_rounded, size: 5.5.w),
                      label: Text(
                        'VIEW FINDING SUMMARY',
                        style: TextStyle(
                          fontFamily: AppTextStyles.fontFamily,
                          fontSize: AppTextStyles.fontSizeCaptionLarge,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 1.5.h),
                  SizedBox(
                    width: double.infinity,
                    height: 5.8.h,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.stitchOnSurface,
                        side: const BorderSide(color: AppColors.stitchOutlineVariant),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(3.w),
                        ),
                      ),
                      onPressed: () => context.go(HomeScreen.router),
                      icon: Icon(Icons.arrow_back_rounded, size: 5.2.w),
                      label: Text(
                        'BACK TO HOME',
                        style: TextStyle(
                          fontFamily: AppTextStyles.fontFamily,
                          fontSize: AppTextStyles.fontSizeCaptionLarge,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

