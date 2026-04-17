import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../common/navigation/nav_helper.dart';
import '../../common/theme/design_tokens.dart';
import '../../common/widgets/app_scaffold.dart';

class PaymentServicesScreen extends StatelessWidget {
  const PaymentServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final services = const <(String, String, IconData)>[
      (
        'Elektr energiyasi',
        'Shaxsiy hisob bo\'yicha to\'lov',
        Icons.electric_bolt,
      ),
      ('Suv ta\'minoti', 'Hududiy suv xizmati', Icons.water_drop_outlined),
      (
        'Gaz ta\'minoti',
        'Kommunal gaz to\'lovi',
        Icons.local_fire_department_outlined,
      ),
      ('Mobil aloqa', 'Telefon raqamiga to\'lov', Icons.phone_android),
      ('Internet', 'Provayder uchun to\'lov', Icons.wifi),
      ('TV xizmatlari', 'Raqamli televideniye', Icons.live_tv_outlined),
    ];

    return AppScaffold(
      title: 'To\'lov markazi',
      currentIndex: 1,
      onNavTap: (index) => navigateFromBottomNav(context, index),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Xizmatlar',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 6),
                Text(
                  'Barcha kundalik to\'lovlarni bir joydan amalga oshiring.',
                  style: TextStyle(color: AppColors.body),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...services.map(
            (service) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.paymentAmount),
                child: Ink(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceSoft,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.primarySoft,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(service.$3, color: AppColors.primary),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              service.$1,
                              style: const TextStyle(
                                fontSize: 16,
                                color: AppColors.heading,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              service.$2,
                              style: const TextStyle(color: AppColors.body),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right, color: AppColors.gray500),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
