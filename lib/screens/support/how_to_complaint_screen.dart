import 'package:flutter/material.dart';

class HowToComplaintScreen extends StatelessWidget {
  const HowToComplaintScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text('كيفية تقديم شكوى'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildStep(
            number: 1,
            title: 'استعراض واختيار',
            description: 'من الصفحة الرئيسية اختر الشكوى المناسبة لك من قائمة المحافظات',
          ),
          _buildStep(
            number: 2,
            title: 'تعبئة المعلومات',
            description: 'املأ المعلومات المطلوبة مع رفع صورة عن المشكلة',
          ),
          _buildStep(
            number: 3,
            title: 'مراجعة المعلومات',
            description: 'راجع جميع البيانات والتأكد من صحتها قبل الإرسال',
          ),
          _buildStep(
            number: 4,
            title: 'إرسال الشكوى',
            description: 'اضغط على زر إرسال الشكوى ليتم إرسالها إلى الجهة المختصة',
          ),
        ],
      ),
    );
  }

  Widget _buildStep({
    required int number,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFF00695C),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '$number',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: TextStyle(fontSize: 15, height: 1.5, color: Colors.grey[700]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}