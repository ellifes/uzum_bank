import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../app/routes.dart';
import '../../common/theme/design_tokens.dart';
import '../../state/app_state.dart';

class PaymentAmountScreen extends StatefulWidget {
  const PaymentAmountScreen({super.key});

  @override
  State<PaymentAmountScreen> createState() => _PaymentAmountScreenState();
}

class _PaymentAmountScreenState extends State<PaymentAmountScreen> {
  final _commentController = TextEditingController();
  int _amount = 120000;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _setQuickAmount(int amount) {
    setState(() {
      _amount = amount;
    });
  }

  Future<void> _confirmPayment() async {
    if (_amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Avval to\'lov summasini tanlang')),
      );
      return;
    }

    final appState = context.read<AppState>();
    appState.setLoading(true);
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    appState.setLoading(false);
    Navigator.pushNamed(context, AppRoutes.paymentReceipt);
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<AppState>().isLoading;

    return Scaffold(
      backgroundColor: AppColors.backgroundSoft,
      appBar: AppBar(title: const Text('To\'lov miqdori'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: AppColors.primarySoft,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'EL',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Elektr energiyasi',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'ID: 123456789',
                      style: TextStyle(color: AppColors.body),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surfaceSoft,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                Text(
                  _formatMoney(_amount),
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Mavjud balans: 12 450 000 UZS',
                  style: TextStyle(color: AppColors.body),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Tezkor summa',
            style: TextStyle(
              color: AppColors.gray600,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _QuickAmountChip(amount: 50000, onTap: _setQuickAmount),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickAmountChip(amount: 120000, onTap: _setQuickAmount),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickAmountChip(amount: 300000, onTap: _setQuickAmount),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _commentController,
            decoration: const InputDecoration(
              hintText: 'Izoh (ixtiyoriy)',
              suffixIcon: Icon(Icons.edit_note_outlined),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: isLoading ? null : _confirmPayment,
            child: Text(isLoading ? 'Yuborilmoqda...' : 'To\'lovni yakunlash'),
          ),
        ],
      ),
    );
  }

  String _formatMoney(int amount) {
    return amount.toString().replaceAllMapped(
          RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]} ',
        ) +
        ' UZS';
  }
}

class _QuickAmountChip extends StatelessWidget {
  const _QuickAmountChip({required this.amount, required this.onTap});

  final int amount;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(amount),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
          boxShadow: const [
            BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.05), blurRadius: 2),
          ],
        ),
        child: Center(
          child: Text(
            amount.toString().replaceAllMapped(
              RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
              (m) => '${m[1]},',
            ),
            style: GoogleFonts.publicSans(
              fontSize: 14,
              height: 20 / 14,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryLight,
            ),
          ),
        ),
      ),
    );
  }
}
