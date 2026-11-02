import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';
import '../../screens/home/controller/home_controller.dart';

class FlowStockBottomNavBar extends StatelessWidget {
  final VoidCallback? onScanTap;
  final VoidCallback? onProfileTap;

  const FlowStockBottomNavBar({
    super.key,
    this.onScanTap,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeController>(
      builder: (context, controller, _) {
        final selectedIndex = controller.selectedNavIndex;
        final barHeight = AppDimensions.homeBottomNavBarHeight;
        final scanSize = AppDimensions.homeScanButtonOuterSize;
        final elevationOffset = 2.8.h;

        return SafeArea(
          top: false,
          bottom: true,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(
                left: 4.w,
                right: 4.w,
                bottom: 1.5.h,
              ),
              child: SizedBox(
                height: barHeight + elevationOffset,
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.bottomCenter,
                  children: [
                    // Floating Pill Navigation Bar
                    Container(
                      height: barHeight,
                      width: double.infinity,
                      constraints: BoxConstraints(maxWidth: 92.w),
                      padding: EdgeInsets.symmetric(horizontal: 7.w),
                      decoration: BoxDecoration(
                        color: AppColors.stitchSurfaceContainerLowest,
                        borderRadius: BorderRadius.circular(barHeight),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.8),
                          width: 1.5,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: AppColors.stitchNavGlow,
                            blurRadius: 28,
                            offset: Offset(0, 10),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Left Tab: Grid / Dashboard
                          InkWell(
                            onTap: () => controller.setNavIndex(0),
                            borderRadius: BorderRadius.circular(999),
                            child: Padding(
                              padding: EdgeInsets.all(2.w),
                              child: _DashboardGridIcon(
                                color: selectedIndex == 0
                                    ? AppColors.stitchPrimaryContainer
                                    : AppColors.stitchSecondary,
                                size: AppDimensions.homeNavIconSize,
                              ),
                            ),
                          ),

                          // Empty space for the protruding center scan button
                          SizedBox(width: scanSize),

                          // Right Tab: Profile
                          InkWell(
                            onTap: () {
                              controller.setNavIndex(2);
                              onProfileTap?.call();
                            },
                            borderRadius: BorderRadius.circular(999),
                            child: Padding(
                              padding: EdgeInsets.all(2.w),
                              child: Icon(
                                Icons.person_rounded,
                                size: AppDimensions.homeNavIconSize + 0.5.w,
                                color: selectedIndex == 2
                                    ? AppColors.stitchPrimaryContainer
                                    : AppColors.stitchSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Center Floating Scan Button (Protruding)
                    Positioned(
                      top: 0,
                      child: GestureDetector(
                        onTap: () {
                          controller.setNavIndex(1);
                          onScanTap?.call();
                        },
                        child: Container(
                          width: scanSize,
                          height: scanSize,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.stitchNavHalo,
                            boxShadow: const [
                              BoxShadow(
                                color: AppColors.stitchNavGlow,
                                blurRadius: 18,
                                offset: Offset(0, 6),
                              ),
                            ],
                          ),
                          padding: EdgeInsets.all(1.3.w),
                          child: Container(
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.stitchPrimaryContainer,
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x33000000),
                                  blurRadius: 6,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Center(
                              child: _BarcodeCrosshairIcon(
                                size: AppDimensions.homeScanIconSize,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DashboardGridIcon extends StatelessWidget {
  final Color color;
  final double size;

  const _DashboardGridIcon({
    required this.color,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    final boxSize = (size - 1.2.w) / 2;
    final r = 0.8.w;

    return SizedBox(
      width: size,
      height: size,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: boxSize,
                height: boxSize,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(r),
                ),
              ),
              SizedBox(width: 1.0.w),
              Container(
                width: boxSize,
                height: boxSize,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(r),
                ),
              ),
            ],
          ),
          SizedBox(height: 1.0.w),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: boxSize,
                height: boxSize,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(r),
                ),
              ),
              SizedBox(width: 1.0.w),
              Container(
                width: boxSize,
                height: boxSize,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(r),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BarcodeCrosshairIcon extends StatelessWidget {
  final double size;
  final Color color;

  const _BarcodeCrosshairIcon({
    required this.size,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _BarcodeCrosshairPainter(color: color),
    );
  }
}

class _BarcodeCrosshairPainter extends CustomPainter {
  final Color color;

  _BarcodeCrosshairPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = size.width * 0.10
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final w = size.width;
    final h = size.height;
    final cornerLen = w * 0.28;
    final r = w * 0.12;

    // Top-Left corner
    final pathTL = Path()
      ..moveTo(0, cornerLen)
      ..lineTo(0, r)
      ..arcToPoint(Offset(r, 0), radius: Radius.circular(r))
      ..lineTo(cornerLen, 0);
    canvas.drawPath(pathTL, paint);

    // Top-Right corner
    final pathTR = Path()
      ..moveTo(w - cornerLen, 0)
      ..lineTo(w - r, 0)
      ..arcToPoint(Offset(w, r), radius: Radius.circular(r))
      ..lineTo(w, cornerLen);
    canvas.drawPath(pathTR, paint);

    // Bottom-Left corner
    final pathBL = Path()
      ..moveTo(0, h - cornerLen)
      ..lineTo(0, h - r)
      ..arcToPoint(Offset(r, h), radius: Radius.circular(r), clockwise: false)
      ..lineTo(cornerLen, h);
    canvas.drawPath(pathBL, paint);

    // Bottom-Right corner
    final pathBR = Path()
      ..moveTo(w - cornerLen, h)
      ..lineTo(w - r, h)
      ..arcToPoint(Offset(w, h - r), radius: Radius.circular(r), clockwise: false)
      ..lineTo(w, h - cornerLen);
    canvas.drawPath(pathBR, paint);

    // Center horizontal scanning line
    final linePaint = Paint()
      ..color = color
      ..strokeWidth = size.width * 0.09
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(w * 0.24, h * 0.5),
      Offset(w * 0.76, h * 0.5),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _BarcodeCrosshairPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

