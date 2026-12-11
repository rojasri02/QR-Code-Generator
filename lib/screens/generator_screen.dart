
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../theme/app_theme.dart';
import 'preview_screen.dart';

class GeneratorScreen extends StatelessWidget {
  final String data;
  final String type;

  const GeneratorScreen({
    super.key,
    required this.data,
    required this.type,
  });

  void copyContent(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: data));

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Content copied successfully! ✨'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppTheme.deepPlum,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.softCream,
      appBar: AppBar(
        title: const Text(
          'QR Generator',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppTheme.softCream,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Icon(
                Icons.check_circle_rounded,
                color: Color(0xFF79A982),
                size: 48,
              ),

              const SizedBox(height: 12),

              const Text(
                'QR Generated Successfully! ✨',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepPlum,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Your input has been converted into a QR code.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54),
              ),

              const SizedBox(height: 35),

              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.lavender.withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: QrImageView(
                  data: data,
                  version: QrVersions.auto,
                  size: 220,
                  backgroundColor: Colors.white,
                  eyeStyle: const QrEyeStyle(
                    eyeShape: QrEyeShape.square,
                    color: AppTheme.deepPlum,
                  ),
                  dataModuleStyle: const QrDataModuleStyle(
                    dataModuleShape: QrDataModuleShape.square,
                    color: AppTheme.deepPlum,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppTheme.lilac,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$type Content',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.deepPlum,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SelectableText(
                      data,
                      style: const TextStyle(
                        color: AppTheme.deepPlum,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: () => copyContent(context),
                  icon: const Icon(Icons.copy_rounded),
                  label: const Text('Copy Original Content'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.deepPlum,
                    side: const BorderSide(
                      color: AppTheme.lavender,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PreviewScreen(
                          data: data,
                          type: type,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.visibility_rounded),
                  label: const Text('View QR Preview'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
