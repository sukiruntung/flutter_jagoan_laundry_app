import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/components/custom_appbar.dart';
import '../../../core/constants/colors.dart';

class QrScannerPage extends StatefulWidget {
  const QrScannerPage({super.key});

  @override
  State<QrScannerPage> createState() => _QrScannerPageState();
}

class _QrScannerPageState extends State<QrScannerPage> {
  MobileScannerController cameraController = MobileScannerController();
  String? _scanResult;
  bool _isDetected = false;

  @override
  void initState() {
    super.initState();
  }

  void _foundBarcode(BarcodeCapture capture) {
    if (_isDetected) return;

    final List<Barcode> barcodes = capture.barcodes;
    final Barcode? barcode = barcodes.isNotEmpty ? barcodes.first : null;

    if (barcode != null && barcode.rawValue != null) {
      setState(() {
        _scanResult = barcode.rawValue;
        _isDetected = true;
      });
      cameraController.stop();

      // Auto return result after scanning
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          Navigator.of(context).pop(_scanResult);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: const CustomAppBar(
        title: 'Scan QR Code',
        backgroundColor: Colors.black,
        backIconColor: Colors.white,
        titleColor: Colors.white,
      ),
      body: _buildQrView(),
    );
  }

  Widget _buildQrView() {
    return Column(
      children: [
        Expanded(
          flex: 4,
          child: Stack(
            children: [
              MobileScanner(
                controller: cameraController,
                onDetect: _foundBarcode,
              ),
              // Scanner overlay
              Container(
                decoration: ShapeDecoration(
                  shape: QrScannerOverlayShape(
                    borderColor: AppColors.primary,
                    borderRadius: 10,
                    borderLength: 30,
                    borderWidth: 10,
                    cutOutSize: 250,
                  ),
                ),
              ),
              // Flash toggle button
              Positioned(
                top: 20,
                right: 20,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: IconButton(
                    onPressed: () {
                      cameraController.toggleTorch();
                    },
                    icon: const Icon(Icons.flash_auto, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 1,
          child: Container(
            color: Colors.black,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _scanResult != null
                      ? 'Hasil Scan: $_scanResult'
                      : 'Arahkan kamera ke QR Code',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                if (_scanResult != null)
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop(_scanResult);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Gunakan Hasil Scan'),
                  ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _scanResult = null;
                      _isDetected = false;
                    });
                    cameraController.start();
                  },
                  child: const Text(
                    'Scan Ulang',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }
}

class QrScannerOverlayShape extends ShapeBorder {
  const QrScannerOverlayShape({
    this.borderColor = Colors.white,
    this.borderWidth = 3.0,
    this.overlayColor = const Color.fromRGBO(0, 0, 0, 80),
    this.borderRadius = 0,
    this.borderLength = 40,
    double? cutOutSize,
    double? cutOutWidth,
    double? cutOutHeight,
  }) : cutOutWidth = cutOutWidth ?? cutOutSize ?? 250,
       cutOutHeight = cutOutHeight ?? cutOutSize ?? 250;

  final Color borderColor;
  final double borderWidth;
  final Color overlayColor;
  final double borderRadius;
  final double borderLength;
  final double cutOutWidth;
  final double cutOutHeight;

  @override
  EdgeInsetsGeometry get dimensions => const EdgeInsets.all(10);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return Path()
      ..fillType = PathFillType.evenOdd
      ..addPath(getOuterPath(rect), Offset.zero);
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    Path path = Path()..addRect(rect);
    final center = rect.center;
    final cutOutRect = Rect.fromCenter(
      center: center,
      width: cutOutWidth,
      height: cutOutHeight,
    );

    path = Path.combine(
      PathOperation.difference,
      path,
      Path()..addRRect(
        RRect.fromRectAndRadius(cutOutRect, Radius.circular(borderRadius)),
      ),
    );
    return path;
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    final width = rect.width;
    final height = rect.height;
    final borderWidthSize = borderWidth;
    final borderLengthSize = borderLength;
    final centerWidth = width / 2;
    final centerHeight = height / 2;
    final cutOutLeft = centerWidth - cutOutWidth / 2;
    final cutOutTop = centerHeight - cutOutHeight / 2;

    final borderPaint = Paint()
      ..color = borderColor
      ..strokeWidth = borderWidthSize
      ..style = PaintingStyle.stroke;

    final overlayPaint = Paint()..color = overlayColor;

    final cutOutRect = Rect.fromLTWH(
      cutOutLeft,
      cutOutTop,
      cutOutWidth,
      cutOutHeight,
    );
    final outerRect = Rect.fromLTWH(0, 0, width, height);
    final cutOutRRect = RRect.fromRectAndRadius(
      cutOutRect,
      Radius.circular(borderRadius),
    );

    canvas.drawPath(
      Path.combine(
        PathOperation.difference,
        Path()..addRect(outerRect),
        Path()..addRRect(cutOutRRect),
      ),
      overlayPaint,
    );

    // Top left
    final topLeftPath = Path()
      ..moveTo(cutOutLeft - borderWidthSize / 2, cutOutTop + borderLengthSize)
      ..lineTo(cutOutLeft - borderWidthSize / 2, cutOutTop)
      ..lineTo(cutOutLeft + borderLengthSize, cutOutTop);
    canvas.drawPath(topLeftPath, borderPaint);

    // Top right
    final topRightPath = Path()
      ..moveTo(cutOutLeft + cutOutWidth - borderLengthSize, cutOutTop)
      ..lineTo(cutOutLeft + cutOutWidth + borderWidthSize / 2, cutOutTop)
      ..lineTo(
        cutOutLeft + cutOutWidth + borderWidthSize / 2,
        cutOutTop + borderLengthSize,
      );
    canvas.drawPath(topRightPath, borderPaint);

    // Bottom left
    final bottomLeftPath = Path()
      ..moveTo(
        cutOutLeft - borderWidthSize / 2,
        cutOutTop + cutOutHeight - borderLengthSize,
      )
      ..lineTo(cutOutLeft - borderWidthSize / 2, cutOutTop + cutOutHeight)
      ..lineTo(cutOutLeft + borderLengthSize, cutOutTop + cutOutHeight);
    canvas.drawPath(bottomLeftPath, borderPaint);

    // Bottom right
    final bottomRightPath = Path()
      ..moveTo(
        cutOutLeft + cutOutWidth - borderLengthSize,
        cutOutTop + cutOutHeight,
      )
      ..lineTo(
        cutOutLeft + cutOutWidth + borderWidthSize / 2,
        cutOutTop + cutOutHeight,
      )
      ..lineTo(
        cutOutLeft + cutOutWidth + borderWidthSize / 2,
        cutOutTop + cutOutHeight - borderLengthSize,
      );
    canvas.drawPath(bottomRightPath, borderPaint);
  }

  @override
  ShapeBorder scale(double t) {
    return QrScannerOverlayShape(
      borderColor: borderColor,
      borderWidth: borderWidth,
      overlayColor: overlayColor,
    );
  }
}
