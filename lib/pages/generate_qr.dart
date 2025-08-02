import 'package:flutter/material.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

class GenerateQr extends StatefulWidget {
  const GenerateQr({super.key});

  @override
  State<GenerateQr> createState() => _GenerateQrState();
}

class _GenerateQrState extends State<GenerateQr> {
  String? msg;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Generate QR Code',
            style: TextStyle(fontSize: 28, color: Colors.pinkAccent),
          ),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.popAndPushNamed(context, '/scan');
              },
              icon: Icon(Icons.qr_code_scanner, color: Colors.pinkAccent),
            ),
          ],
        ),

        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 20),
                Text(
                  'Enter your website link:',
                  style: TextStyle(fontSize: 20),
                ),
                SizedBox(height: 10),
                TextField(
                  onSubmitted: (value) {
                    setState(() {
                      msg = value;
                    });
                  },
                ),

                if (msg != null) PrettyQrView.data(data: msg!),
                //used data: msg! for null safety(!)
                //zaate mesg null na hoy.
              ],
            ),
          ),
        ),
      ),
    );
  }
}
