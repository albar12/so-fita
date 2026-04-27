import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '/path.dart';

class QrScanner extends StatefulWidget {
  const QrScanner({super.key, required this.isBarcode});

  final bool isBarcode;

  @override
  State<QrScanner> createState() => _QrScannerState();
}

class _QrScannerState extends State<QrScanner> with WidgetsBindingObserver {
  late MobileScannerController controller;
  StreamSubscription<BarcodeCapture>? _subscription;
  bool isScanned = false;

  @override
  void initState() {
    super.initState();
    controller = MobileScannerController();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    isScanned = false;

    // Reset scanWindow tiap kali masuk
    controller.start().then((_) {
      controller.updateScanWindow(
        widget.isBarcode ? Rect.fromLTWH(0.1, 0.4, 0.8, 0.2) : Rect.fromLTWH(0.25, 0.25, 0.5, 0.5),
      );
    });

    _subscription?.cancel();
    _subscription = controller.barcodes.listen(_handleBarcode);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _subscription?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!controller.value.isInitialized || !controller.value.hasCameraPermission) return;

    if (state == AppLifecycleState.resumed) {
      controller.start();
    } else if (state == AppLifecycleState.paused) {
      controller.stop();
    }
  }

  void _handleBarcode(BarcodeCapture capture) {
    if (isScanned) return;

    for (final barcode in capture.barcodes) {
      final String? code = barcode.rawValue;
      if (code != null) {
        isScanned = true;
        debugPrint('Kode ditemukan: $code');

        // Tutup halaman dan kirim hasil
        Future.microtask(() async {
          await controller.stop();
          if (mounted) Navigator.pop(context, code);
        });

        break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Scan QR / Barcode", style: FontFamilyConstant.primaryFont.copyWith()),
      ),
      body: Stack(
        children: [
          MobileScanner(controller: controller, onDetect: _handleBarcode, fit: BoxFit.cover),
          Center(
            child: Container(
              width: 250,
              height: widget.isBarcode ? 50 : 250,
              decoration: BoxDecoration(
                border: Border.all(color: ColorConstant.lightGray, width: 3),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                decoration: ShapeDecoration(
                  color: ColorConstant.black.withOpacity(0.5),
                  shape: _ScannerOverlayShape(cutOutSize: 100, isBarcode: widget.isBarcode),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScannerOverlayShape extends ShapeBorder {
  final double cutOutSize;
  final bool isBarcode;

  const _ScannerOverlayShape({required this.cutOutSize, required this.isBarcode});

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    final path = Path()..addRect(rect);
    final cutOutRect = Rect.fromCenter(
      center: rect.center,
      width: 250,
      height: isBarcode ? 50 : 250,
    );
    path.addRect(cutOutRect);
    return Path.combine(PathOperation.difference, path, Path()..addRect(cutOutRect));
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {}

  @override
  ShapeBorder scale(double t) => this;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    throw UnimplementedError();
  }
}
