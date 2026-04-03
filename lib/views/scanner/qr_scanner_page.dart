import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:get/get.dart';
import 'dart:async';
import '../../resources/styles/colors.dart';
import '../../controllers/scanner_controller.dart'; // Import your controller

class ScreenScannerPage extends StatefulWidget {
  const ScreenScannerPage({super.key});

  @override
  State<ScreenScannerPage> createState() => _ScreenScannerPageState();
}
class _ScreenScannerPageState extends State<ScreenScannerPage> {
  Barcode? _barcode;
  MobileScannerController cameraController = MobileScannerController();
  final ScannerController _scannerController = Get.put(ScannerController());

  bool _isProcessing = false;
  String _statusMessage = 'Ready to scan';
  bool _scannerActive = true;
  bool _isTorchOn = false;

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }

  void _handleBarcode(BarcodeCapture barcodes) async {
    if (_isProcessing || !_scannerActive) return;

    final barcode = barcodes.barcodes.firstOrNull;
    if (barcode == null || barcode.displayValue == null) return;

    setState(() {
      _barcode = barcode;
      _isProcessing = true;
      _scannerActive = false;
      _statusMessage = 'Verifying...';
    });
    // Stop scanner temporarily
    await cameraController.stop();
    final scannedValue = barcode.displayValue!;
    // Verify ticket through API
    await _verifyTicket(scannedValue);
    // Resume scanning after delay
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        _isProcessing = false;
        _scannerActive = true;
        _statusMessage = 'Ready to scan';
        _barcode = null; // Clear previous scan
      });
      await cameraController.start();
    }
  }
  Future<void> _verifyTicket(String ticketSignature) async {
    try {
      final response = await _scannerController.scannerVerification(
       value: ticketSignature
      ).timeout(const Duration(seconds: 15));
      if (mounted) {
        setState(() {
          _statusMessage = 'Verification successful!';
        });
        // Show success dialog with response data
        _showResultDialog(
          'Ticket Verified',
          'Ticket has been verified successfully!',
          Colors.green,
          Icons.check_circle,
          response,
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _statusMessage = 'Verification failed';
        });

        // Show error dialog
        _showResultDialog(
          'Verification Failed',
          e.toString().contains('Exception:')
              ? e.toString().replaceAll('Exception:', '').trim()
              : 'Failed to verify ticket. Please try again.',
          Colors.red,
          Icons.error,
          null,
        );
      }
    }
  }

  void _showResultDialog(
      String title,
      String message,
      Color color,
      IconData icon,
      Map<String, dynamic>? responseData,
      ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message,
              style: const TextStyle(fontSize: 15),
            ),
            if (responseData != null) ...[
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 8),
              const Text(
                'Details:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),
              // Display response data
              ...responseData.entries.map((entry) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  '${entry.key}: ${entry.value}',
                  style: const TextStyle(fontSize: 13),
                ),
              )),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text(
              'OK',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.shortestSide >= 600;
    final scannerSize = isTablet ? 280.0 : size.width * 0.65;
    final overlaySize = scannerSize + 20;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: AppColour.archaeologyColor,
        elevation: 0,
        title: Text(
          'CeTMS Scanner',
          style: TextStyle(
            color: AppColour.whiteColor,
            letterSpacing: 0.5,
            fontSize: isTablet ? 24 : 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColour.whiteColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Stack(
        children: [
          // Full screen scanner
          MobileScanner(
            controller: cameraController,
            onDetect: _handleBarcode,
          ),

          // Dark overlay
          Container(
            color: Colors.black.withValues(alpha:0.6),
          ),

          // Transparent scanner area
          Center(
            child: Container(
              height: scannerSize,
              width: scannerSize,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _isProcessing
                      ? Colors.orange
                      : _scannerActive
                      ? Colors.blue.withValues(alpha:0.8)
                      : Colors.green,
                  width: 2,
                ),
              ),
            ),
          ),

          // Animated corner brackets
          Center(
            child: SizedBox(
              height: overlaySize,
              width: overlaySize,
              child: Stack(
                children: [
                  _buildCornerBracket(Alignment.topLeft),
                  _buildCornerBracket(Alignment.topRight),
                  _buildCornerBracket(Alignment.bottomLeft),
                  _buildCornerBracket(Alignment.bottomRight),
                ],
              ),
            ),
          ),

          // Scanning line animation
          if (_scannerActive && !_isProcessing)
            Center(
              child: SizedBox(
                height: scannerSize,
                width: scannerSize,
                child: _ScanningLine(),
              ),
            ),

          // Instructions at the top
          Positioned(
            top: isTablet ? 80 : 60,
            left: 20,
            right: 20,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha:0.7),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Position QR Code in Frame",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: isTablet ? 22 : 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Ticket will be verified automatically",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: isTablet ? 16 : 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Status and scanned value at bottom
          Positioned(
            bottom: isTablet ? 60 : 40,
            left: 20,
            right: 20,
            child: Column(
              children: [
                // Status indicator
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: _isProcessing
                        ? Colors.orange.withValues(alpha:0.9)
                        : _scannerActive
                        ? Colors.blue.withValues(alpha:0.9)
                        : Colors.green.withValues(alpha:0.9),
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: (_isProcessing
                            ? Colors.orange
                            : _scannerActive
                            ? Colors.blue
                            : Colors.green).withValues(alpha:0.3),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_isProcessing)
                        const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      else
                        Icon(
                          _scannerActive ? Icons.qr_code_scanner : Icons.check_circle,
                          color: Colors.white,
                          size: 20,
                        ),
                      const SizedBox(width: 10),
                      Text(
                        _statusMessage,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: isTablet ? 16 : 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Scanned value display
                if (_barcode != null && _isProcessing)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha:0.8),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.orange.withValues(alpha:0.5)),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Verifying Ticket:',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _barcode?.displayValue ?? 'No value',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isTablet ? 16 : 14,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),

          // Flashlight toggle (top right)
          Positioned(
            top: 20,
            right: 20,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha:0.6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                icon: Icon(
                  _isTorchOn ? Icons.flash_on : Icons.flash_off,
                  color: Colors.white,
                ),
                onPressed: () async {
                  await cameraController.toggleTorch();
                  setState(() {
                    _isTorchOn = !_isTorchOn;
                  });
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCornerBracket(Alignment alignment) {
    return Align(
      alignment: alignment,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          border: Border(
            top: alignment == Alignment.topLeft || alignment == Alignment.topRight
                ? const BorderSide(color: Colors.blue, width: 4)
                : BorderSide.none,
            bottom: alignment == Alignment.bottomLeft || alignment == Alignment.bottomRight
                ? const BorderSide(color: Colors.blue, width: 4)
                : BorderSide.none,
            left: alignment == Alignment.topLeft || alignment == Alignment.bottomLeft
                ? const BorderSide(color: Colors.blue, width: 4)
                : BorderSide.none,
            right: alignment == Alignment.topRight || alignment == Alignment.bottomRight
                ? const BorderSide(color: Colors.blue, width: 4)
                : BorderSide.none,
          ),
        ),
      ),
    );
  }
}

// Animated scanning line
class _ScanningLine extends StatefulWidget {
  @override
  State<_ScanningLine> createState() => _ScanningLineState();
}

class _ScanningLineState extends State<_ScanningLine> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Align(
          alignment: Alignment(0, -1 + (_controller.value * 2)),
          child: Container(
            height: 2,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.blue,
                  Colors.blue,
                  Colors.transparent,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withValues(alpha:0.5),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}