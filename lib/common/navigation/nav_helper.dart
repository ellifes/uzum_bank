import 'package:flutter/material.dart';

import '../../app/routes.dart';

void navigateFromBottomNav(BuildContext context, int index) {
  final route = switch (index) {
    0 => AppRoutes.dashboard,
    1 => AppRoutes.paymentServices,
    2 => AppRoutes.paymentHistory,
    _ => AppRoutes.profile,
  };

  final current = ModalRoute.of(context)?.settings.name;
  if (current == route) {
    return;
  }

  Navigator.pushReplacementNamed(context, route);
}
