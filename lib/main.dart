import 'package:flutter/material.dart';
import 'package:qr_code_scanner/pages/generate_qr.dart';
import 'package:qr_code_scanner/pages/scan_qr.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QR Code Scanner',
      debugShowCheckedModeBanner: false,
      initialRoute: '/scan',
      routes: {
        '/scan': (context) => const ScanQr(),
        '/generate': (context) => const GenerateQr(),
      },
    );
  }
}
