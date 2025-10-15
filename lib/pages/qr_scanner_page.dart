import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

import 'dart:ui' as ui;

import 'dart:html';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';

class QrScannerPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      // Web placeholder
      return Scaffold(
        appBar: AppBar(title: const Text('QR Scanner')),
        body: const Center(
          child: Text(
            'QR Scanner not supported on Web!',
            style: TextStyle(fontSize: 18),
          ),
        ),
      );
    } else {
      return _MobileQrScanner();
    }
  }
}

// Mobile-only QR scanner
class _MobileQrScanner extends StatefulWidget {
  @override
  _MobileQrScannerState createState() => _MobileQrScannerState();
}

class _MobileQrScannerState extends State<_MobileQrScanner> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QR Scanner')),
      body: QRView(
        key: qrKey,
        onQRViewCreated: _onQRViewCreated,
        overlay: QrScannerOverlayShape(
          borderColor: Theme.of(context).colorScheme.secondary,
          borderRadius: 8,
          borderLength: 24,
          borderWidth: 6,
          cutOutSize: MediaQuery.of(context).size.width * 0.7,
        ),
        onPermissionSet: (ctrl, p) {
          if (!p) {
            showDialog<void>(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text('Camera permission'),
                content: const Text('Camera permission was denied.'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('OK'),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }

  void _onQRViewCreated(QRViewController qc) {
    controller = qc;

    controller!.scannedDataStream.listen((scanData) {
      if (_isProcessing) return;
      _isProcessing = true;

      final code = scanData.code;
      if (code != null && mounted) {
        Navigator.of(context).pop(code);
      } else {
        _isProcessing = false;
      }
    });
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}
  