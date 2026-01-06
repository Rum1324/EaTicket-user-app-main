import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class CustomQRcode extends StatelessWidget {
  const CustomQRcode({super.key, required this.body});

  final String body;

  @override
  Widget build(BuildContext context) {
    return QrImageView(
      data: body,
      version: QrVersions.auto,
      gapless: false,
      padding: const EdgeInsets.all(20),
      // embeddedImage: const AssetImage('assets/img/XTC_Logo.png'),
      // embeddedImageStyle: const QrEmbeddedImageStyle(size: Size(60, 60)),
    );
  }
}
