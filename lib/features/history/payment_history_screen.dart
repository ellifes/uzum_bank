import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../common/navigation/nav_helper.dart';
import '../../common/theme/design_tokens.dart';
import '../../common/widgets/app_scaffold.dart';
import '../../state/app_state.dart';

class PaymentHistoryScreen extends StatelessWidget {
  const PaymentHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = context.watch<AppState>().history;

    return AppScaffold(
      title: 'To\'lovlar tarixi',
      currentIndex: 2,
      onNavTap: (index) => navigateFromBottomNav(context, index),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _FilterChip(label: 'Barchasi', selected: true),
              const SizedBox(width: 8),
              _FilterChip(label: 'Kommunal'),
              const SizedBox(width: 8),
              _FilterChip(label: 'Aloqa'),
            ],
          ),
          const SizedBox(height: 16),
          ...history.map(
            (item) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.primarySoft,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.receipt_long,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['title'] ?? '',
                          style: const TextStyle(
                            color: AppColors.heading,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item['date'] ?? '',
                          style: const TextStyle(color: AppColors.body),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        item['amount'] ?? '',
                        style: const TextStyle(
                          color: AppColors.heading,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        item['status'] ?? '',
                        style: const TextStyle(
                          color: AppColors.green500,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, this.selected = false});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? AppColors.primarySoft : AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: selected ? AppColors.primaryBorderSoft : AppColors.border,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? AppColors.primaryLight : AppColors.gray600,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
