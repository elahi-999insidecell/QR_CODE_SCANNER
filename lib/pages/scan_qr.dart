import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanQr extends StatefulWidget {
  const ScanQr({super.key});

  @override
  State<ScanQr> createState() => _ScanQrCodeState();
}

class _ScanQrCodeState extends State<ScanQr> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Scan QR Code',
            style: TextStyle(fontSize: 28, color: Colors.teal),
          ),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.popAndPushNamed(context, '/generate');
              },
              icon: Icon(Icons.qr_code, color: Colors.teal),
            ),
          ],
        ),

        body: SizedBox(
          child: MobileScanner(
            fit: BoxFit.contain,
            controller: MobileScannerController(
              detectionSpeed: DetectionSpeed.noDuplicates,
              returnImage: true,
              facing: CameraFacing.back,
              //no duplicates use korle ekbar i detect kore ekta qr
              //normal use kora jay, taile ekoi qr barbar scan korte thake
            ),
            onDetect: (capture) {
              final List<Barcode> barcodes = capture.barcodes;
              final Uint8List? image = capture.image;

              if (image != null) {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Row(
                        children: [
                          Expanded(child: Text(barcodes.first.rawValue ?? "")),
                          IconButton(
                            onPressed: () {
                              Clipboard.setData(
                                ClipboardData(
                                  text: barcodes.first.rawValue ?? "",
                                ),
                              );

                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(SnackBar(content: Text('Copied')));
                            },
                            icon: Icon(Icons.copy),
                          ),
                        ],
                      ),
                      content: Image(image: MemoryImage(image)),
                    );
                  },
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
