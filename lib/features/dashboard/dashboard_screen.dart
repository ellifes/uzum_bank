import 'package:flutter/material.dart';
import '../../app/routes.dart';
import '../../common/navigation/nav_helper.dart';
import '../../common/theme/design_tokens.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDashboard,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const _DashboardHeader(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                children: [
                  _BalanceCard(
                    onAddTap: () =>
                        Navigator.pushNamed(context, AppRoutes.addCard),
                  ),
                  const SizedBox(height: 16),
                  _QuickActions(
                    onTransfersTap: () =>
                        Navigator.pushNamed(context, AppRoutes.paymentAmount),
                    onQrTap: () =>
                        Navigator.pushNamed(context, AppRoutes.paymentAmount),
                    onPaymentsTap: () =>
                        Navigator.pushNamed(context, AppRoutes.paymentServices),
                    onMoreTap: () =>
                        Navigator.pushNamed(context, AppRoutes.addCard),
                  ),
                  const SizedBox(height: 16),
                  const _PromoSection(),
                  const SizedBox(height: 16),
                  const _TransactionsSection(),
                  const SizedBox(height: 16),
                  const _PortfolioHintCard(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) => navigateFromBottomNav(context, index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Asosiy',
          ),
          NavigationDestination(
            icon: Icon(Icons.payments_outlined),
            label: 'To\'lovlar',
          ),
          NavigationDestination(icon: Icon(Icons.history), label: 'Tarix'),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
      decoration: const BoxDecoration(
        color: AppColors.gray900,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: const Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.primarySoft,
            child: Icon(Icons.person, color: AppColors.primary),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Xush kelibsiz', style: TextStyle(color: AppColors.body)),
                Text(
                  'Uzum foydalanuvchisi',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
          Icon(Icons.notifications_none, color: AppColors.gray700),
        ],
      ),
    );
  }
}

class _BalanceCard extends StatelessWidget {
  const _BalanceCard({required this.onAddTap});

  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1C304F), Color(0xFF132238)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Umumiy balans', style: TextStyle(color: AppColors.body)),
          const SizedBox(height: 6),
          const Text(
            '12 450 000 UZS',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text('•••• 4582'),
              ),
              TextButton.icon(
                onPressed: onAddTap,
                icon: const Icon(Icons.add, color: AppColors.primaryLight),
                label: const Text('Karta qo\'shish'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({
    required this.onTransfersTap,
    required this.onQrTap,
    required this.onPaymentsTap,
    required this.onMoreTap,
  });

  final VoidCallback onTransfersTap;
  final VoidCallback onQrTap;
  final VoidCallback onPaymentsTap;
  final VoidCallback onMoreTap;

  @override
  Widget build(BuildContext context) {
    final items = <(String, IconData, VoidCallback)>[
      ('O\'tkazma', Icons.sync_alt, onTransfersTap),
      ('QR', Icons.qr_code_scanner, onQrTap),
      ('To\'lov', Icons.account_balance_wallet_outlined, onPaymentsTap),
      ('Qo\'shimcha', Icons.add_card_outlined, onMoreTap),
    ];

    return Row(
      children: items
          .map(
            (item) => Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: InkWell(
                  onTap: item.$3,
                  borderRadius: BorderRadius.circular(14),
                  child: Ink(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        Icon(item.$2, color: AppColors.primary),
                        const SizedBox(height: 6),
                        Text(item.$1, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _PromoSection extends StatelessWidget {
  const _PromoSection();

  @override
  Widget build(BuildContext context) {
    return Container(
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
            'Bugungi taklif',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 6),
          Text(
            'Karta orqali barcha kommunal to\'lovlarda 1.5% cashback.',
            style: TextStyle(color: AppColors.body),
          ),
        ],
      ),
    );
  }
}

class _TransactionsSection extends StatelessWidget {
  const _TransactionsSection();

  @override
  Widget build(BuildContext context) {
    return Container(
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
            'Oxirgi operatsiyalar',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 10),
          _TransactionLine(title: 'Elektr to\'lovi', amount: '-120 000 UZS'),
          _TransactionLine(title: 'Internet to\'lovi', amount: '-89 000 UZS'),
          _TransactionLine(title: 'Telefon to\'lovi', amount: '-45 000 UZS'),
        ],
      ),
    );
  }
}

class _TransactionLine extends StatelessWidget {
  const _TransactionLine({required this.title, required this.amount});

  final String title;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: AppColors.body)),
          Text(amount, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _PortfolioHintCard extends StatelessWidget {
  const _PortfolioHintCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const Icon(Icons.insights_outlined, color: AppColors.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Moliyaviy maslahat',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 3),
                Text(
                  'Bu oy xarajatlaringiz 8% kamaydi. Davom eting.',
                  style: TextStyle(color: AppColors.gray600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
