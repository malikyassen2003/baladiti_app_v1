import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        title: const Text(
          'الإعدادات',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // قسم الحساب
            _buildSectionTitle('الحساب'),
            _buildSettingsTile(
              icon: Icons.edit,
              title: 'رقم الهاتف',
              subtitle: '+962777777777',
            ),
            _buildSettingsTile(icon: Icons.edit, title: 'تعديل كلمة المرور'),
            _buildSettingsTile(icon: Icons.edit, title: 'ربط / تعديل حساب سند'),

            const SizedBox(height: 24),

            // قسم التطبيق
            _buildSectionTitle('التطبيق'),
            _buildSettingsTile(
              icon: Icons.edit,
              title: 'أبعادات اللغة',
              subtitle: 'العربية',
            ),
            _buildSettingsTile(title: 'حجم الخط'),
            _buildSettingsTile(title: 'تغير المظهر المرئي'),

            const SizedBox(height: 24),

            // قسم الخصوصية
            _buildSectionTitle('الخصوصية'),
            _buildSettingsTile(title: 'سياسة الخصوصية'),
            _buildSettingsTile(title: 'شروط الاستخدام'),

            const SizedBox(height: 50),

            // زر تسجيل الخروج
            Center(
              child: TextButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('تسجيل الخروج'),
                      content: const Text('هل أنت متأكد؟'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('إلغاء'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            'تسجيل الخروج',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text(
                  'تسجيل الخروج',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ==================== الدوال الخاصة (خارج build) ====================

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildSettingsTile({
    IconData? icon,
    required String title,
    String? subtitle,
  }) {
    return Material(
      color: Colors.white,
      child: ListTile(
        leading: icon != null ? Icon(icon, color: Colors.teal) : null,
        title: Text(title, style: const TextStyle(fontSize: 16)),
        subtitle: subtitle != null
            ? Text(subtitle, style: TextStyle(color: Colors.grey[600]))
            : null,
        trailing: const Icon(Icons.chevron_left, color: Colors.grey),
        onTap: () {},
      ),
    );
  }
}