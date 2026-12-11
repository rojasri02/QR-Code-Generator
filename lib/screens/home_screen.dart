
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'generator_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController inputController = TextEditingController();

  String selectedType = 'Text';

  @override
  void dispose() {
    inputController.dispose();
    super.dispose();
  }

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

  bool isValidUrl(String value) {
    final uri = Uri.tryParse(value);

    return uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty &&
        uri.host.contains('.');
  }

  void generateQR() {
    final input = inputController.text.trim();

    // Empty input validation
    if (input.isEmpty) {
      showMessage('Please enter text or URL ✨');
      return;
    }

    // URL validation
    if (selectedType == 'URL' && !isValidUrl(input)) {
      showMessage('Please enter a valid website URL!');
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GeneratorScreen(
          data: input,
          type: selectedType,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 15),

              // App Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.lilac,
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: const Icon(
                      Icons.qr_code_2_rounded,
                      color: AppTheme.deepPlum,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'QR Magic',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.deepPlum,
                        ),
                      ),
                      Text(
                        'Your little QR creator',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 35),

              const Text(
                'Create Your',
                style: TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepPlum,
                ),
              ),
              const Text(
                'Own QR Code ✨',
                style: TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFAA83D8),
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Turn your text or website link into a QR code easily.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 28),

              // Input Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.lavender.withValues(alpha: 0.25),
                      blurRadius: 18,
                      offset: const Offset(0, 7),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Choose QR Type',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.deepPlum,
                      ),
                    ),

                    const SizedBox(height: 18),

                    Row(
                      children: [
                        Expanded(
                          child: typeButton(
                            'Text',
                            Icons.text_fields_rounded,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: typeButton(
                            'URL',
                            Icons.link_rounded,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    Text(
                      selectedType == 'Text'
                          ? 'Enter Your Text'
                          : 'Enter Website URL',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.deepPlum,
                      ),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: inputController,
                      maxLines: selectedType == 'Text' ? 4 : 2,
                      keyboardType: selectedType == 'URL'
                          ? TextInputType.url
                          : TextInputType.multiline,
                      decoration: InputDecoration(
                        hintText: selectedType == 'Text'
                            ? 'Type something here...'
                            : 'https://example.com',
                        filled: true,
                        fillColor: AppTheme.softCream,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: AppTheme.lavender,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: generateQR,
                        icon: const Icon(Icons.qr_code_rounded),
                        label: const Text(
                          'Generate QR Code',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Cute Tip Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      AppTheme.lilac,
                      AppTheme.babyPink,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.lightbulb_outline_rounded,
                      size: 35,
                      color: AppTheme.deepPlum,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Enter your text or link and create your QR code in seconds!',
                        style: TextStyle(
                          color: AppTheme.deepPlum,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Text / URL Selection Button
  Widget typeButton(String type, IconData icon) {
    final isSelected = selectedType == type;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedType = type;
          inputController.clear();
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.lilac : AppTheme.softCream,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected
                ? AppTheme.lavender
                : Colors.transparent,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: AppTheme.deepPlum,
              size: 25,
            ),
            const SizedBox(height: 6),
            Text(
              type,
              style: const TextStyle(
                color: AppTheme.deepPlum,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
