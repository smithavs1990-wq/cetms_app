import 'package:flutter/services.dart';
class PosPrinterHelper {
  static const MethodChannel _ch = MethodChannel('pos_printer_sdk');
  static Future<void> printText(String text, {int feed = 4}) async {
    await _ch.invokeMethod('printText', {'text': text, 'feed': feed});
  }
  static Future<void> printTextWithLogosAndQr({
    required String text,
    Uint8List? leftLogo,
    Uint8List? rightLogo,
    Uint8List? qrPng,
    int feed = 2,
    // new tuning params
    int logoWidthPx = 180,        // per logo bitmap target width
    int logoMaxHeightPx = 80,     // clamp height
    int qrSizePx = 100,           // square size
    int qrMarginPx = 4,           // quiet zone
    String align = 'right',      // text/headers alignment
    String logosAlign = 'row',    // 'row' or 'stack'
    int topPaddingDots = 0,       // before logos
    int betweenLogosDots = 8,     // gap between left/right
    int betweenLogosQrDots = 10,  // gap between logo row and QR
    int afterQrDots = 8,          // gap after QR
    int lineSpacing = 0,          // ESC/POS line spacing override
  }) async {
    await _ch.invokeMethod('printTextWithLogosAndQr', {
      'text': text,
      'feed': feed,
      'leftLogo': leftLogo,
      'rightLogo': rightLogo,
      'qrPng': qrPng,
      'align': align,
      'logosAlign': logosAlign,
      'logoWidthPx': logoWidthPx,
      'logoMaxHeightPx': logoMaxHeightPx,
      'qrSizePx': qrSizePx,
      'qrMarginPx': qrMarginPx,
      'topPaddingDots': topPaddingDots,
      'betweenLogosDots': betweenLogosDots,
      'betweenLogosQrDots': betweenLogosQrDots,
      'afterQrDots': afterQrDots,
      'lineSpacing': lineSpacing,
    });
  }

}
