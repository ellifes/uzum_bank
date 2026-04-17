import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../common/navigation/nav_helper.dart';
import '../../common/theme/design_tokens.dart';
import '../../common/widgets/app_scaffold.dart';

class PaymentReceiptScreen extends StatelessWidget {
  const PaymentReceiptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'To\'lov yakuni',
      currentIndex: 1,
      onNavTap: (index) => navigateFromBottomNav(context, index),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: AppColors.green500,
                      size: 30,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Muvaffaqiyatli to\'landi',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                _ReceiptRow(label: 'Miqdor', value: '120 000 UZS'),
                _ReceiptRow(label: 'Xizmat', value: 'Elektr energiyasi'),
                _ReceiptRow(label: 'Sana', value: '17 Apr 2026'),
                _ReceiptRow(
                  label: 'Status',
                  value: 'Bajarildi',
                  valueColor: AppColors.green500,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ElevatedButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.dashboard,
              (route) => false,
            ),
            child: const Text('Asosiy sahifaga qaytish'),
          ),
        ],
      ),
    );
  }
}

class _ReceiptRow extends StatelessWidget {
  const _ReceiptRow({
    required this.label,
    required this.value,
    this.valueColor = AppColors.heading,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.body)),
          Text(
            value,
            style: TextStyle(color: valueColor, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
