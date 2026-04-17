import 'package:flutter/material.dart';

import '../features/auth/forgot_password_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/register_screen.dart';
import '../features/auth/security_verification_screen.dart';
import '../features/cards/add_card_screen.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/history/payment_history_screen.dart';
import '../features/payments/payment_amount_screen.dart';
import '../features/payments/payment_receipt_screen.dart';
import '../features/payments/payment_services_screen.dart';
import '../features/profile/profile_settings_screen.dart';

class AppRoutes {
  static const String login = '/';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String security = '/security';

  static const String dashboard = '/dashboard';
  static const String addCard = '/add-card';

  static const String paymentServices = '/payment-services';
  static const String paymentAmount = '/payment-amount';
  static const String paymentReceipt = '/payment-receipt';

  static const String paymentHistory = '/payment-history';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> get routes => {
    login: (_) => const LoginScreen(),
    register: (_) => const RegisterScreen(),
    forgotPassword: (_) => const ForgotPasswordScreen(),
    security: (_) => const SecurityVerificationScreen(),
    dashboard: (_) => const DashboardScreen(),
    addCard: (_) => const AddCardScreen(),
    paymentServices: (_) => const PaymentServicesScreen(),
    paymentAmount: (_) => const PaymentAmountScreen(),
    paymentReceipt: (_) => const PaymentReceiptScreen(),
    paymentHistory: (_) => const PaymentHistoryScreen(),
    profile: (_) => const ProfileSettingsScreen(),
  };
}
