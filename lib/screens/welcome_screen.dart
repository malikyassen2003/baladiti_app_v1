import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(flex: 2),

              // اللوجو كصورة
              Image.asset(
                'assets/images/logo_baladiti.png',
                height: 140,
                fit: BoxFit.contain,
              ),

              const Spacer(flex: 3),

              // زر تسجيل الدخول
              _buildButton(
                label: 'تسجيل الدخول',
                isFilled: true,
                onPressed: () => Navigator.pushReplacementNamed(context, '/sign_in'),
              ),

              const SizedBox(height: 16),

              // زر إنشاء حساب
              _buildButton(
                label: 'إنشاء حساب',
                isFilled: false,
                onPressed: () => Navigator.pushReplacementNamed(context, '/sign_up'),
              ),

              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButton({
    required String label,
    required bool isFilled,
    required VoidCallback onPressed,
  }) {
    const primary = Color(0xFF00695C);

    return isFilled
        ? ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
            ),
            child: Text(
              label,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          )
        : OutlinedButton(
            onPressed: onPressed,
            style: OutlinedButton.styleFrom(
              foregroundColor: primary,
              side: const BorderSide(color: primary, width: 2),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(
              label,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          );
  }
}