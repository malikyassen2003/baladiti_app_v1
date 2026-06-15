import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          'المساعدة والدعم',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'المساعدة والدعم',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'كيفية الاستخدام',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 32),

            _buildSupportItem(
              title: 'كيفية تقديم شكوى',
              onTap: () => Navigator.pushNamed(context, '/how_to_complaint'),
            ),
            _buildSupportItem(
              title: 'كيفية متابعة حالة الشكوى',
              onTap: () {},
            ),
            _buildSupportItem(
              title: 'كيفية تعديل بيانات الحساب',
              onTap: () {},
            ),

            const SizedBox(height: 40),

            // قسم الدعم والاستفسارات
            const Text(
              'الدعم والاستفسارات',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Text(
              'إذا واجهتك مشكلة في استخدام التطبيق أو تريد التواصل معنا، يمكنك التواصل معنا من خلال البريد الإلكتروني.',
              style: TextStyle(fontSize: 15, height: 1.5, color: Colors.grey[700]),
            ),

            const SizedBox(height: 24),

            // زر التواصل
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: فتح الإيميل أو الاتصال
                },
                icon: const Icon(Icons.email),
                label: const Text('تواصل معنا'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00695C),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),

            const SizedBox(height: 12),
            const Center(
              child: Text(
                'email@example.com',
                style: TextStyle(color: Colors.teal, fontSize: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportItem({
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontSize: 16)),
        trailing: const Icon(Icons.chevron_left, color: Colors.grey),
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
    );
  }
}