import 'dart:ui' as ui;
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
Future<Uint8List> loadAssetPng(String path) async {
  final bd = await rootBundle.load(path);
  return bd.buffer.asUint8List();
}
Future<Uint8List> makeQrPng(String data, {double size = 220}) async {
  final painter = QrPainter(
    data: data,
    version: QrVersions.auto,
    gapless: true,

    // NEW: Use styles instead of deprecated color fields
    eyeStyle: const QrEyeStyle(
      eyeShape: QrEyeShape.square,
      color: ui.Color(0xFF000000),
    ),
    dataModuleStyle: const QrDataModuleStyle(
      dataModuleShape: QrDataModuleShape.square,
      color: ui.Color(0xFF000000),
    ),
  );

  final img = await painter.toImage(size);
  final byteData = await img.toByteData(format: ui.ImageByteFormat.png);

  return byteData!.buffer.asUint8List();
}
