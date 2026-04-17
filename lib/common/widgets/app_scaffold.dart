import 'package:flutter/material.dart';

import '../theme/design_tokens.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    required this.title,
    required this.body,
    super.key,
    this.currentIndex,
    this.onNavTap,
    this.showNavBar = true,
    this.actions,
  });

  final String title;
  final Widget body;
  final int? currentIndex;
  final ValueChanged<int>? onNavTap;
  final bool showNavBar;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: AppColors.backgroundSoft,
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(16, topPadding + 8, 16, 12),
            decoration: const BoxDecoration(
              color: AppColors.gray900,
              border: Border(bottom: BorderSide(color: AppColors.border)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.heading,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (actions != null) ...actions!,
              ],
            ),
          ),
          Expanded(
            child: SafeArea(
              top: false,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: body,
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: showNavBar
          ? NavigationBar(
              selectedIndex: currentIndex ?? 0,
              onDestinationSelected: onNavTap,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  label: 'Asosiy',
                ),
                NavigationDestination(
                  icon: Icon(Icons.payments_outlined),
                  label: 'To\'lovlar',
                ),
                NavigationDestination(
                  icon: Icon(Icons.history),
                  label: 'Tarix',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  label: 'Profil',
                ),
              ],
            )
          : null,
    );
  }
}
