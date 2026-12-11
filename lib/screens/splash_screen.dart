
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppTheme.lilac,
              AppTheme.babyPink,
              AppTheme.softCream,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // QR Logo
              Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(35),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.deepPlum.withValues(alpha: 0.12),
                      blurRadius: 25,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.qr_code_2_rounded,
                  size: 100,
                  color: AppTheme.deepPlum,
                ),
              ),

              const SizedBox(height: 30),

              // App Name
              const Text(
                'QR Magic',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepPlum,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Create. Save. Share.',
                style: TextStyle(
                  fontSize: 16,
                  color: AppTheme.deepPlum,
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                'Your little QR creator ✨',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.deepPlum,
                ),
              ),

              const SizedBox(height: 45),

              // Get Started Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 45),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                          const HomeScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'Get Started',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Made with ♥',
                style: TextStyle(
                  fontSize: 13,
                  color: AppTheme.deepPlum,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
