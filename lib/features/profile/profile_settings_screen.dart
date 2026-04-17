import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../common/navigation/nav_helper.dart';
import '../../common/theme/design_tokens.dart';
import '../../common/widgets/app_scaffold.dart';

class ProfileSettingsScreen extends StatefulWidget {
  const ProfileSettingsScreen({super.key});

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  bool _notify = true;
  bool _darkMode = true;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Profil va sozlamalar',
      currentIndex: 3,
      onNavTap: (index) => navigateFromBottomNav(context, index),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: AppColors.primarySoft,
                  child: Icon(Icons.person, color: AppColors.primary),
                ),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Uzum foydalanuvchisi',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      '+998 90 123 45 67',
                      style: TextStyle(color: AppColors.body),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _SettingsTile(
            icon: Icons.lock_outline,
            title: 'Xavfsizlik sozlamalari',
            onTap: () => Navigator.pushNamed(context, AppRoutes.security),
          ),
          _SwitchTile(
            icon: Icons.notifications_none,
            title: 'Bildirishnomalar',
            value: _notify,
            onChanged: (value) => setState(() => _notify = value),
          ),
          _SwitchTile(
            icon: Icons.dark_mode_outlined,
            title: 'Tungi dizayn',
            value: _darkMode,
            onChanged: (value) => setState(() => _darkMode = value),
          ),
          _SettingsTile(
            icon: Icons.history,
            title: 'To\'lovlar tarixi',
            onTap: () => Navigator.pushNamed(context, AppRoutes.paymentHistory),
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right, color: AppColors.gray500),
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title),
        trailing: Switch(value: value, onChanged: onChanged),
      ),
    );
  }
}
