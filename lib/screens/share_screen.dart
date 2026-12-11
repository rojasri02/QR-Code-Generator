
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../theme/app_theme.dart';

class ShareScreen extends StatefulWidget {
  final String data;
  final String type;

  const ShareScreen({
    super.key,
    required this.data,
    required this.type,
  });

  @override
  State<ShareScreen> createState() => _ShareScreenState();
}

class _ShareScreenState extends State<ShareScreen> {
  final GlobalKey qrKey = GlobalKey();
  bool isSharing = false;

  void showMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppTheme.deepPlum,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    );
  }

  Future<Uint8List?> captureQR() async {
    try {
      final boundary = qrKey.currentContext?.findRenderObject()
      as RenderRepaintBoundary?;

      if (boundary == null || boundary.debugNeedsPaint) {
        return null;
      }

      final ui.Image image = await boundary.toImage(pixelRatio: 3);

      final byteData = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );

      image.dispose();

      return byteData?.buffer.asUint8List();
    } catch (e) {
      return null;
    }
  }

  Future<void> shareQR() async {
    if (isSharing) return;

    setState(() => isSharing = true);

    try {
      await WidgetsBinding.instance.endOfFrame;

      final bytes = await captureQR();

      if (bytes == null) {
        throw Exception('Unable to capture QR image');
      }

      final result = await SharePlus.instance.share(
        ShareParams(
          text: 'My QR Code (${'${widget.type}'}):\n${widget.data}',
          files: [
            XFile.fromData(
              bytes,
              name: 'QR_Magic.png',
              mimeType: 'image/png',
            ),
          ],
        ),
      );

      if (!mounted) return;

      if (result.status == ShareResultStatus.unavailable) {
        showMessage('Sharing is not available on this device.');
      }
    } catch (e) {
      if (mounted) {
        showMessage('Unable to share QR. Please try again.');
      }
    } finally {
      if (mounted) {
        setState(() => isSharing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.softCream,
      appBar: AppBar(
        title: const Text(
          'Share QR Code',
          style: TextStyle(
            color: AppTheme.deepPlum,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppTheme.softCream,
        iconTheme: const IconThemeData(
          color: AppTheme.deepPlum,
        ),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Text(
                'Share Your QR 💜',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepPlum,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Share your QR code with friends and family.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54),
              ),

              const SizedBox(height: 35),

              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.lavender.withValues(alpha: 0.25),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: RepaintBoundary(
                  key: qrKey,
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(12),
                    child: QrImageView(
                      data: widget.data,
                      version: QrVersions.auto,
                      size: 220,
                      backgroundColor: Colors.white,
                      eyeStyle: const QrEyeStyle(
                        color: AppTheme.deepPlum,
                      ),
                      dataModuleStyle: const QrDataModuleStyle(
                        color: AppTheme.deepPlum,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppTheme.babyPink,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${widget.type} Content',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.deepPlum,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SelectableText(
                      widget.data,
                      style: const TextStyle(
                        color: AppTheme.deepPlum,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: isSharing ? null : shareQR,
                  icon: isSharing
                      ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                      : const Icon(Icons.share_rounded),
                  label: Text(
                    isSharing ? 'Preparing...' : 'Share QR Code',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
