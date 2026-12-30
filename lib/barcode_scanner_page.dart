import 'dart:async';

import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:halal_food/app_router.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:halal_food/theme/app_theme.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:halal_food/scanner_button_widgets.dart';
import 'package:halal_food/scanner_error_widget.dart';

@RoutePage()
class BarcodeScannerPage extends StatefulWidget {
  const BarcodeScannerPage({super.key});

  @override
  State<BarcodeScannerPage> createState() => _BarcodeScannerPageState();
}

class _BarcodeScannerPageState extends State<BarcodeScannerPage>
    with WidgetsBindingObserver {
  final MobileScannerController controller = MobileScannerController(
    torchEnabled: true,
    formats: <BarcodeFormat>[
      BarcodeFormat.code39,
      BarcodeFormat.code93,
      BarcodeFormat.code128,
      BarcodeFormat.ean8,
      BarcodeFormat.ean13,
      BarcodeFormat.itf,
      BarcodeFormat.upcA,
      BarcodeFormat.upcE,
    ],
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(controller.start());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
        return;
      case AppLifecycleState.resumed:
        unawaited(controller.start());
      case AppLifecycleState.inactive:
        unawaited(controller.stop());
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;
    final scanWidth = isPortrait ? size.width * 0.8 : size.height * 0.8;
    final scanHeight = isPortrait ? size.width * 0.52 : size.height * 0.52;
    final scanWindow = Rect.fromCenter(
      center: size.center(Offset(0, -(scanHeight * 0.2))),
      width: scanWidth,
      height: scanHeight,
    );

    return Scaffold(
      backgroundColor: AppColors.scannerDark,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Center(
            child: MobileScanner(
              controller: controller,
              scanWindow: scanWindow,
              errorBuilder: (context, error) {
                return ScannerErrorWidget(error: error);
              },
              onDetect: (code) {
                final String barcode = code.barcodes.first.rawValue ?? '';

                if (barcode.isNotEmpty && barcode.length >= 8) {
                  context.router.replace(ResultRoute(barcode: barcode));
                }
              },
            ),
          ),
          ValueListenableBuilder(
            valueListenable: controller,
            builder: (context, value, child) {
              if (!value.isInitialized ||
                  !value.isRunning ||
                  value.error != null) {
                return const SizedBox();
              }

              return CustomPaint(
                painter: ScannerOverlay(scanWindow: scanWindow),
              );
            },
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
                  child: Row(
                    children: [
                      const AppBackButton(dark: true),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          AppLocalizations.of(context)!.barcodeScanning,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    AppLocalizations.of(context)!.scanning,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.fromLTRB(32, 0, 32, 28),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ToggleFlashlightButton(controller: controller),
                      SwitchCameraButton(controller: controller),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Future<void> dispose() async {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
    await controller.dispose();
  }
}

class ScannerOverlay extends CustomPainter {
  const ScannerOverlay({
    required this.scanWindow,
    this.borderRadius = 20,
  });

  final Rect scanWindow;
  final double borderRadius;

  @override
  void paint(Canvas canvas, Size size) {
    final backgroundPath = Path()..addRect(Rect.largest);
    final rrect = RRect.fromRectAndRadius(
      scanWindow,
      Radius.circular(borderRadius),
    );
    final cutoutPath = Path()..addRRect(rrect);

    final backgroundPaint = Paint()
      ..color = AppColors.scannerDark.withValues(alpha: 0.62)
      ..style = PaintingStyle.fill
      ..blendMode = BlendMode.dstOut;

    canvas.saveLayer(Offset.zero & size, Paint());
    canvas.drawPath(backgroundPath, Paint()..color = AppColors.scannerDark.withValues(alpha: 0.62));
    canvas.drawPath(cutoutPath, Paint()..blendMode = BlendMode.clear);
    canvas.restore();

    // Subtle thin frame around cutout
    final framePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawRRect(rrect, framePaint);

    // Bold white L-shaped corners matching 06-scanner.png
    const cornerLen = 30.0;
    final cornerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round;

    final l = scanWindow.left;
    final t = scanWindow.top;
    final r = scanWindow.right;
    final b = scanWindow.bottom;

    // Top-left
    canvas.drawLine(Offset(l, t + cornerLen), Offset(l, t + borderRadius * 0.4), cornerPaint);
    canvas.drawLine(Offset(l + borderRadius * 0.4, t), Offset(l + cornerLen, t), cornerPaint);
    // Top-right
    canvas.drawLine(Offset(r - cornerLen, t), Offset(r - borderRadius * 0.4, t), cornerPaint);
    canvas.drawLine(Offset(r, t + borderRadius * 0.4), Offset(r, t + cornerLen), cornerPaint);
    // Bottom-left
    canvas.drawLine(Offset(l, b - cornerLen), Offset(l, b - borderRadius * 0.4), cornerPaint);
    canvas.drawLine(Offset(l + borderRadius * 0.4, b), Offset(l + cornerLen, b), cornerPaint);
    // Bottom-right
    canvas.drawLine(Offset(r - cornerLen, b), Offset(r - borderRadius * 0.4, b), cornerPaint);
    canvas.drawLine(Offset(r, b - borderRadius * 0.4), Offset(r, b - cornerLen), cornerPaint);

    // Subtle red scan line in center
    final linePaint = Paint()
      ..color = AppColors.haram
      ..strokeWidth = 2.5;
    canvas.drawLine(
      Offset(l + 18, scanWindow.center.dy),
      Offset(r - 18, scanWindow.center.dy),
      linePaint,
    );
    // Suppress unused warning cleanly if any
    backgroundPaint.color;
  }

  @override
  bool shouldRepaint(ScannerOverlay oldDelegate) {
    return scanWindow != oldDelegate.scanWindow ||
        borderRadius != oldDelegate.borderRadius;
  }
}
