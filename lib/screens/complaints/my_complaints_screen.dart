import 'package:flutter/material.dart';

class MyComplaintsScreen extends StatelessWidget {
  const MyComplaintsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          'متابعة الشكاوى',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildComplaintCard(
            complaintId: '10234',
            status: 'تم التنفيذ',
            statusColor: Colors.green,
            title: 'حفرة في الشارع الرئيسي',
            location: 'جبل الحسين - شارع الملكة رانيا',
            dateSubmitted: '2026 مارس 14',
            lastUpdate: '2026 مارس 12',
          ),
          const SizedBox(height: 12),

          _buildComplaintCard(
            complaintId: '10235',
            status: 'قيد المعالجة',
            statusColor: Colors.orange,
            title: 'تراكم النفايات بجانب الحديقة',
            location: 'حدادا - قرب حديقة زهران',
            dateSubmitted: '2026 مارس 10',
            lastUpdate: '2026 مارس 10',
          ),
          const SizedBox(height: 12),

          _buildComplaintCard(
            complaintId: '10239',
            status: 'مرفوضة',
            statusColor: Colors.red,
            title: ' أعمال بناء متأخرة',
            location: 'عبدون - شارع الأمير هاشم',
            dateSubmitted: '2026 مارس 3',
            lastUpdate: '2026 مارس 2',
          ),
        ],
      ),
    );
  }

  Widget _buildComplaintCard({
    required String complaintId,
    required String status,
    required Color statusColor,
    required String title,
    required String location,
    required String dateSubmitted,
    required String lastUpdate,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // رقم الشكوى + الحالة
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '#$complaintId',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // عنوان الشكوى
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

          // الموقع
          Row(
            children: [
              const Icon(Icons.location_on, size: 18, color: Colors.grey),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  location,
                  style: TextStyle(color: Colors.grey[700], fontSize: 14),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // التواريخ
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'تم تقديمها: $dateSubmitted',
                style: TextStyle(color: Colors.grey[600], fontSize: 13),
              ),
              Text(
                'آخر تحديث: $lastUpdate',
                style: TextStyle(color: Colors.grey[600], fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }
}