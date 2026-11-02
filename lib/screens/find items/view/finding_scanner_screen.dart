import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_constants.dart';
import '../../../constants/app_text_styles.dart';
import '../controller/finding_controller.dart';
import 'finding_task_completed_screen.dart';

class FindingScannerScreen extends StatefulWidget {
  static const String router = AppConstants.findingScannerRoute;
  const FindingScannerScreen({super.key});

  @override
  State<FindingScannerScreen> createState() => _FindingScannerScreenState();
}

class _FindingScannerScreenState extends State<FindingScannerScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _laserAnimController;
  late final Animation<double> _laserAnim;

  @override
  void initState() {
    super.initState();
    _laserAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
    _laserAnim = Tween<double>(begin: 0.1, end: 0.9).animate(
      CurvedAnimation(
        parent: _laserAnimController,
        curve: Curves.easeInOut,
      ),
    );

    // Ensure scanner is initialized if not already active
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final controller = context.read<FindingController>();
        if (controller.cameraController == null || !controller.cameraPermissionGranted) {
          controller.initScanner();
        }
      }
    });
  }

  @override
  void dispose() {
    _laserAnimController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FindingController>(
      builder: (context, controller, _) {
        final matchedItem = controller.matchedItem;

        return Scaffold(
          backgroundColor: AppColors.stitchSurface,
          body: Stack(
            children: [
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.2.h),
                  child: Column(
                    children: [
                      // Top Utility Bar
                      _TopUtilityBar(controller: controller),
                      SizedBox(height: 1.4.h),

                      // Real-Time Mission Telemetry Card
                      _TelemetryCard(controller: controller),
                      SizedBox(height: 1.6.h),

                      // Viewfinder Viewport
                      Expanded(
                        child: _CameraViewfinder(
                          controller: controller,
                          laserAnim: _laserAnim,
                        ),
                      ),
                      SizedBox(height: 1.2.h),
                    ],
                  ),
                ),
              ),

              // Item Found Overlay / Modal (Screen 3)
              if (matchedItem != null)
                _ItemFoundModal(
                  controller: controller,
                  onTaskCompleted: () {
                    context.pushReplacement(FindingTaskCompletedScreen.router);
                  },
                ),

              // Item Not Matched Floating Red Pop-up (Non-blocking, continuous scan)
              if (controller.unmatchedBarcode != null)
                Positioned(
                  top: 1.5.h,
                  left: 4.w,
                  right: 4.w,
                  child: SafeArea(
                    child: _ItemNotMatchedPopup(
                      controller: controller,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// -------------------------------------------------------------
// Top Utility Bar
// -------------------------------------------------------------
class _TopUtilityBar extends StatelessWidget {
  final FindingController controller;

  const _TopUtilityBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    final session = controller.currentSession;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.stitchSurfaceContainer,
                borderRadius: BorderRadius.circular(2.5.w),
              ),
              child: IconButton(
                icon: Icon(
                  Icons.arrow_back_rounded,
                  color: AppColors.stitchOnSurface,
                  size: 5.5.w,
                ),
                onPressed: () => context.pop(),
              ),
            ),
            SizedBox(width: 3.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 2.w,
                      height: 2.w,
                      decoration: const BoxDecoration(
                        color: AppColors.stitchTertiary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 1.5.w),
                    Text(
                      'CONTINUOUS OPTIC',
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontFamily,
                        fontSize: AppTextStyles.fontSizeCaptionSmall,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.8,
                        color: AppColors.stitchTertiary,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 0.2.h),
                Text(
                  session?.taskName ?? 'Batch Active',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: AppTextStyles.fontSizeCaptionLarge,
                    fontWeight: FontWeight.bold,
                    color: AppColors.stitchOnSurface,
                  ),
                ),
              ],
            ),
          ],
        ),

        // Sound & Torch Toggles
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: controller.soundEnabled
                    ? AppColors.stitchSurfaceContainerHigh
                    : AppColors.stitchSurfaceContainer,
                borderRadius: BorderRadius.circular(2.5.w),
              ),
              child: IconButton(
                icon: Icon(
                  controller.soundEnabled
                      ? Icons.volume_up_rounded
                      : Icons.volume_off_rounded,
                  color: controller.soundEnabled
                      ? AppColors.stitchPrimary
                      : AppColors.stitchOutline,
                  size: 5.2.w,
                ),
                onPressed: controller.toggleSound,
              ),
            ),
            SizedBox(width: 2.w),
            Container(
              decoration: BoxDecoration(
                color: controller.torchEnabled
                    ? AppColors.stitchPrimary
                    : AppColors.stitchSurfaceContainerHigh,
                borderRadius: BorderRadius.circular(2.5.w),
              ),
              child: IconButton(
                icon: Icon(
                  controller.torchEnabled
                      ? Icons.flashlight_on_rounded
                      : Icons.flashlight_off_rounded,
                  color: controller.torchEnabled
                      ? Colors.white
                      : AppColors.stitchOnSurfaceVariant,
                  size: 5.2.w,
                ),
                onPressed: controller.toggleTorch,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// -------------------------------------------------------------
// Real-Time Telemetry Bento Card
// -------------------------------------------------------------
class _TelemetryCard extends StatelessWidget {
  final FindingController controller;

  const _TelemetryCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(3.5.w),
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
          Text(
            'Scanning for Missing Items',
            style: AppTextStyles.homeSectionTitle,
          ),
          SizedBox(height: 1.2.h),

          // 3-Column Metrics Bento
          Row(
            children: [
              // Total Target
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 1.2.h),
                  decoration: BoxDecoration(
                    color: AppColors.stitchSurfaceContainer,
                    borderRadius: BorderRadius.circular(2.2.w),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Target',
                        style: TextStyle(
                          fontFamily: AppTextStyles.fontFamily,
                          fontSize: AppTextStyles.fontSizeCaptionSmall,
                          color: AppColors.stitchOnSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: 0.4.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '${controller.totalCount}',
                            style: AppTextStyles.homeGreetingTitle,
                          ),
                          SizedBox(width: 1.w),
                          Text(
                            'SKUs',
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
              ),
              SizedBox(width: 2.w),

              // Found
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 1.2.h),
                  decoration: BoxDecoration(
                    color: AppColors.stitchTertiary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(2.2.w),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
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
                      SizedBox(height: 0.4.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '${controller.foundCount}',
                            style: AppTextStyles.homeGreetingTitle.copyWith(
                              color: AppColors.stitchTertiary,
                            ),
                          ),
                          SizedBox(width: 1.w),
                          Text(
                            'rec',
                            style: TextStyle(
                              fontFamily: AppTextStyles.fontFamily,
                              fontSize: AppTextStyles.fontSizeCaptionSmall,
                              color: AppColors.stitchTertiary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 2.w),

              // Remaining
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 1.2.h),
                  decoration: BoxDecoration(
                    color: AppColors.stitchPrimary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(2.2.w),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Remaining',
                        style: TextStyle(
                          fontFamily: AppTextStyles.fontFamily,
                          fontSize: AppTextStyles.fontSizeCaptionSmall,
                          fontWeight: FontWeight.bold,
                          color: AppColors.stitchPrimary,
                        ),
                      ),
                      SizedBox(height: 0.4.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '${controller.remainingCount}',
                            style: AppTextStyles.homeGreetingTitle.copyWith(
                              color: AppColors.stitchPrimary,
                            ),
                          ),
                          SizedBox(width: 1.w),
                          Text(
                            'left',
                            style: TextStyle(
                              fontFamily: AppTextStyles.fontFamily,
                              fontSize: AppTextStyles.fontSizeCaptionSmall,
                              color: AppColors.stitchPrimary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 1.4.h),

          // Progress Bar & Percentage
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Batch Reconciliation',
                style: TextStyle(
                  fontFamily: AppTextStyles.fontFamily,
                  fontSize: AppTextStyles.fontSizeCaptionSmall,
                  color: AppColors.stitchOnSurfaceVariant,
                ),
              ),
              Text(
                '${controller.progressPercent}% Completed',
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
    );
  }
}

// -------------------------------------------------------------
// Camera Viewfinder Viewport with Reticle & Laser Sweep
// -------------------------------------------------------------
class _CameraViewfinder extends StatelessWidget {
  final FindingController controller;
  final Animation<double> laserAnim;

  const _CameraViewfinder({
    required this.controller,
    required this.laserAnim,
  });

  @override
  Widget build(BuildContext context) {
    if (!controller.cameraPermissionGranted) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.stitchInverseSurface,
          borderRadius: BorderRadius.circular(4.w),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(6.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.videocam_off_rounded,
                  color: AppColors.error,
                  size: 14.w,
                ),
                SizedBox(height: 2.h),
                Text(
                  'Camera Permission Required',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: AppTextStyles.fontSizeSubheadingSmall,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 1.h),
                Text(
                  'Flowstock needs camera access to scan product QR & barcodes. Please tap below to allow access.',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: AppTextStyles.fontSizeBodySmall,
                    color: Colors.white70,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 2.5.h),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.stitchPrimary,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.5.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(2.5.w),
                    ),
                  ),
                  onPressed: () async {
                    await controller.initScanner();
                  },
                  icon: Icon(Icons.camera_alt_rounded, size: 5.w),
                  label: Text(
                    'ENABLE CAMERA',
                    style: TextStyle(
                      fontFamily: AppTextStyles.fontFamily,
                      fontSize: AppTextStyles.fontSizeCaptionLarge,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (controller.cameraController == null) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.stitchInverseSurface,
          borderRadius: BorderRadius.circular(4.w),
        ),
        child: const Center(
          child: CircularProgressIndicator(
            color: AppColors.stitchPrimary,
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.stitchInverseSurface,
        borderRadius: BorderRadius.circular(4.w),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 1. MobileScanner Camera View
          Positioned.fill(
            child: MobileScanner(
              controller: controller.cameraController!,
              onDetect: controller.onBarcodeDetected,
              errorBuilder: (context, error) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.all(4.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.videocam_off_rounded,
                          color: AppColors.error,
                          size: 10.w,
                        ),
                        SizedBox(height: 1.5.h),
                        Text(
                          'Camera error: ${error.errorCode}',
                          style: TextStyle(
                            fontFamily: AppTextStyles.fontFamily,
                            fontSize: AppTextStyles.fontSizeBodySmall,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 1.5.h),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.stitchPrimary,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () => controller.initScanner(),
                          icon: Icon(Icons.refresh_rounded, size: 4.5.w),
                          label: const Text('RETRY CAMERA'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // 2. Viewfinder Dimming Mask Overlay
          Positioned.fill(
            child: Container(
              color: Colors.black.withValues(alpha: 0.25),
            ),
          ),

          // 3. Center Reticle Target Frame (60.w x 60.w)
          SizedBox(
            width: 62.w,
            height: 62.w,
            child: Stack(
              children: [
                // Top-Left Corner
                Positioned(
                  top: 0,
                  left: 0,
                  child: _ReticleCorner(isTop: true, isLeft: true),
                ),
                // Top-Right Corner
                Positioned(
                  top: 0,
                  right: 0,
                  child: _ReticleCorner(isTop: true, isLeft: false),
                ),
                // Bottom-Left Corner
                Positioned(
                  bottom: 0,
                  left: 0,
                  child: _ReticleCorner(isTop: false, isLeft: true),
                ),
                // Bottom-Right Corner
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: _ReticleCorner(isTop: false, isLeft: false),
                ),

                // Center Focus Target
                Center(
                  child: Icon(
                    Icons.filter_center_focus_rounded,
                    color: Colors.white.withValues(alpha: 0.35),
                    size: 8.w,
                  ),
                ),

                // Animated Laser Line Sweep
                AnimatedBuilder(
                  animation: laserAnim,
                  builder: (context, child) {
                    return Positioned(
                      top: 62.w * laserAnim.value,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 2.5,
                        decoration: BoxDecoration(
                          color: AppColors.stitchTertiaryFixed,
                          boxShadow: const [
                            BoxShadow(
                              color: AppColors.stitchTertiaryFixed,
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          // 4. Top Overlay Tag: FPS & AI Active
          Positioned(
            top: 2.h,
            left: 3.5.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 2.8.w, vertical: 0.5.h),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                children: [
                  Container(
                    width: 2.w,
                    height: 2.w,
                    decoration: const BoxDecoration(
                      color: AppColors.stitchTertiaryFixed,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 1.5.w),
                  Text(
                    '60 FPS • AI DECODE ACTIVE',
                    style: TextStyle(
                      fontFamily: AppTextStyles.fontFamily,
                      fontSize: AppTextStyles.fontSizeCaptionSmall,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.6,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 5. HUD Notice for Silently Ignored Barcodes
          if (controller.hudIgnoredBarcode != null)
            Positioned(
              bottom: 8.h,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: 1.0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 0.8.h),
                  decoration: BoxDecoration(
                    color: AppColors.stitchInverseSurface.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.not_interested_rounded, size: 4.w, color: Colors.white70),
                      SizedBox(width: 1.5.w),
                      Text(
                        'Ignored non-target: ${controller.hudIgnoredBarcode}',
                        style: TextStyle(
                          fontFamily: AppTextStyles.fontFamily,
                          fontSize: AppTextStyles.fontSizeCaptionSmall,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // 6. Bottom Viewfinder Instruction Text
          Positioned(
            bottom: 2.h,
            left: 4.w,
            right: 4.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.8.h),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(2.w),
              ),
              child: Text(
                'Point camera at barcode • Matched items will pause for confirmation',
                style: TextStyle(
                  fontFamily: AppTextStyles.fontFamily,
                  fontSize: AppTextStyles.fontSizeCaptionSmall,
                  color: Colors.white70,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReticleCorner extends StatelessWidget {
  final bool isTop;
  final bool isLeft;

  const _ReticleCorner({required this.isTop, required this.isLeft});

  @override
  Widget build(BuildContext context) {
    const double length = 24.0;
    const double thickness = 3.5;
    const Color color = AppColors.stitchPrimaryFixedDim;

    return SizedBox(
      width: length,
      height: length,
      child: Stack(
        children: [
          // Horizontal leg
          Positioned(
            top: isTop ? 0 : null,
            bottom: isTop ? null : 0,
            left: isLeft ? 0 : null,
            right: isLeft ? null : 0,
            child: Container(
              width: length,
              height: thickness,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          // Vertical leg
          Positioned(
            top: isTop ? 0 : null,
            bottom: isTop ? null : 0,
            left: isLeft ? 0 : null,
            right: isLeft ? null : 0,
            child: Container(
              width: thickness,
              height: length,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------
// Screen 3: Item Found OK Confirmation Modal (Tactile Green)
// -------------------------------------------------------------
class _ItemFoundModal extends StatelessWidget {
  final FindingController controller;
  final VoidCallback onTaskCompleted;

  const _ItemFoundModal({
    required this.controller,
    required this.onTaskCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final item = controller.matchedItem;
    if (item == null) return const SizedBox.shrink();

    return Container(
      color: Colors.black54,
      alignment: Alignment.bottomCenter,
      child: SafeArea(
        child: Container(
          margin: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: AppColors.stitchSurfaceContainerLowest,
            borderRadius: BorderRadius.circular(4.w),
            boxShadow: const [
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 24,
                offset: Offset(0, 8),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bold Accent Header Band (Tactile Green Anchor)
              Container(
                color: AppColors.stitchTertiaryContainer,
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.4.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.verified_rounded,
                          size: 5.5.w,
                          color: AppColors.stitchTertiaryFixed,
                        ),
                        SizedBox(width: 2.w),
                        Text(
                          'LIVE MATCH CONFIRMED',
                          style: TextStyle(
                            fontFamily: AppTextStyles.fontFamily,
                            fontSize: AppTextStyles.fontSizeCaptionLarge,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.8,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      icon: Icon(Icons.close_rounded, color: Colors.white, size: 5.5.w),
                      onPressed: controller.dismissMatchedModal,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.all(4.5.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Primary Success Title & Badge
                    Row(
                      children: [
                        Container(
                          width: 12.w,
                          height: 12.w,
                          decoration: const BoxDecoration(
                            color: AppColors.stitchTertiaryFixed,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check_circle_rounded,
                            size: 8.w,
                            color: AppColors.stitchTertiary,
                          ),
                        ),
                        SizedBox(width: 3.5.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ITEM FOUND!',
                              style: TextStyle(
                                fontFamily: AppTextStyles.fontFamily,
                                fontSize: AppTextStyles.fontSizeHeadingSmall,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                                color: AppColors.stitchOnSurface,
                              ),
                            ),
                            SizedBox(height: 0.3.h),
                            Text(
                              'Product matched with task manifest',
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
                    SizedBox(height: 2.h),

                    // Matched Target Identifier Block
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(3.5.w),
                      decoration: BoxDecoration(
                        color: AppColors.stitchSurfaceContainerLow,
                        borderRadius: BorderRadius.circular(3.w),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'TARGET IDENTIFIER',
                                style: TextStyle(
                                  fontFamily: AppTextStyles.fontFamily,
                                  fontSize: AppTextStyles.fontSizeCaptionSmall,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.8,
                                  color: AppColors.stitchOnSurfaceVariant,
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.3.h),
                                decoration: BoxDecoration(
                                  color: AppColors.stitchTertiary.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(1.w),
                                ),
                                child: Text(
                                  'Matched Target',
                                  style: TextStyle(
                                    fontFamily: AppTextStyles.fontFamily,
                                    fontSize: AppTextStyles.fontSizeCaptionSmall,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.stitchTertiary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 0.8.h),
                          Text(
                            item.productBarcode,
                            style: TextStyle(
                              fontFamily: AppTextStyles.fontFamily,
                              fontSize: AppTextStyles.fontSizeHeadingLarge,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.0,
                              color: AppColors.stitchOnSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 1.5.h),

                    // Resolution Progress Pill
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                      decoration: BoxDecoration(
                        color: AppColors.stitchSurfaceContainer,
                        borderRadius: BorderRadius.circular(2.w),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Session Resolution',
                            style: TextStyle(
                              fontFamily: AppTextStyles.fontFamily,
                              fontSize: AppTextStyles.fontSizeCaptionSmall,
                              color: AppColors.stitchOnSurfaceVariant,
                            ),
                          ),
                          Text(
                            'Found ${controller.foundCount + 1} of ${controller.totalCount} • ${controller.remainingCount - 1} left',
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
                    SizedBox(height: 1.5.h),

                    // Error notice if database commit failed
                    if (controller.commitError != null) ...[
                      Container(
                        padding: EdgeInsets.all(2.5.w),
                        decoration: BoxDecoration(
                          color: AppColors.errorLight,
                          borderRadius: BorderRadius.circular(2.w),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.error_outline, color: AppColors.error, size: 4.5.w),
                            SizedBox(width: 2.w),
                            Expanded(
                              child: Text(
                                'Update failed: ${controller.commitError}\nPress OK to retry.',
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
                      SizedBox(height: 1.2.h),
                    ],

                    // Supabase Payload Explanation Tag
                    Row(
                      children: [
                        Icon(
                          Icons.cloud_sync_rounded,
                          size: 4.2.w,
                          color: AppColors.stitchPrimary,
                        ),
                        SizedBox(width: 1.5.w),
                        Expanded(
                          child: Text(
                            'Awaiting Operator confirmation before updating Supabase.',
                            style: TextStyle(
                              fontFamily: AppTextStyles.fontFamily,
                              fontSize: AppTextStyles.fontSizeCaptionSmall,
                              color: AppColors.stitchOnSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 2.0.h),

                    // Primary OK Confirmation Action Button
                    SizedBox(
                      width: double.infinity,
                      height: 6.5.h,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.stitchTertiaryContainer,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(2.5.w),
                          ),
                          elevation: 2,
                        ),
                        onPressed: controller.isCommitting
                            ? null
                            : () async {
                                final isFinished = await controller.confirmMatchedItem();
                                if (isFinished == true) {
                                  onTaskCompleted();
                                }
                              },
                        icon: controller.isCommitting
                            ? SizedBox(
                                width: 5.w,
                                height: 5.w,
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : Icon(Icons.check_rounded, size: 6.w),
                        label: Text(
                          controller.isCommitting
                              ? 'COMMITTING TO SUPABASE...'
                              : '[ OK - CONFIRM & RESUME ]',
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
            ],
          ),
        ),
      ),
    );
  }
}

// -------------------------------------------------------------
// Non-Blocking Item Not Matched Floating Red Pop-up
// -------------------------------------------------------------
class _ItemNotMatchedPopup extends StatelessWidget {
  final FindingController controller;

  const _ItemNotMatchedPopup({required this.controller});

  @override
  Widget build(BuildContext context) {
    final barcode = controller.unmatchedBarcode;
    if (barcode == null) return const SizedBox.shrink();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.4.h),
      decoration: BoxDecoration(
        color: AppColors.error,
        borderRadius: BorderRadius.circular(3.5.w),
        boxShadow: const [
          BoxShadow(
            color: Color(0x66000000),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
        border: Border.all(
          color: Colors.white30,
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 10.w,
            height: 10.w,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.close_rounded,
              size: 6.5.w,
              color: AppColors.error,
            ),
          ),
          SizedBox(width: 3.5.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text(
                      'ITEM NOT MATCHED',
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontFamily,
                        fontSize: AppTextStyles.fontSizeCaptionLarge,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.8,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 1.8.w, vertical: 0.2.h),
                      decoration: BoxDecoration(
                        color: Colors.black26,
                        borderRadius: BorderRadius.circular(1.w),
                      ),
                      child: Text(
                        'Not in Task',
                        style: TextStyle(
                          fontFamily: AppTextStyles.fontFamily,
                          fontSize: AppTextStyles.fontSizeCaptionSmall,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 0.3.h),
                Text(
                  barcode,
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: AppTextStyles.fontSizeHeadingSmall,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.8,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 0.2.h),
                Text(
                  'Continuous scan active • Point at another barcode',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: AppTextStyles.fontSizeCaptionSmall,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.close_rounded, color: Colors.white70, size: 5.w),
            onPressed: controller.dismissUnmatchedModal,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}

