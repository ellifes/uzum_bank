import 'package:flutter/material.dart';

import '../../common/theme/design_tokens.dart';
import '../../common/widgets/app_scaffold.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cardNumberController = TextEditingController();
  final _holderController = TextEditingController();
  final _expiryController = TextEditingController();

  @override
  void dispose() {
    _cardNumberController.dispose();
    _holderController.dispose();
    _expiryController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Karta qo\'shildi')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Karta qo\'shish',
      showNavBar: false,
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1A2D4A), Color(0xFF132136)],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'UZUM BANK',
                    style: TextStyle(color: AppColors.primaryLight),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    _cardNumberController.text.isEmpty
                        ? '**** **** **** ****'
                        : _cardNumberController.text,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    _holderController.text.isEmpty
                        ? 'KARTA EGASI'
                        : _holderController.text.toUpperCase(),
                    style: const TextStyle(color: AppColors.body),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _cardNumberController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Karta raqami'),
              onChanged: (_) => setState(() {}),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Karta raqamini kiriting';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _holderController,
              decoration: const InputDecoration(labelText: 'Karta egasi'),
              onChanged: (_) => setState(() {}),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Karta egasini kiriting';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _expiryController,
              decoration: const InputDecoration(
                labelText: 'Amal qilish muddati',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Muddatni kiriting';
                }
                return null;
              },
            ),
            const SizedBox(height: 18),
            ElevatedButton(onPressed: _submit, child: const Text('Saqlash')),
          ],
        ),
      ),
    );
  }
}
