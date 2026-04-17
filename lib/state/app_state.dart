import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  bool _isLoading = false;
  int _bottomNavIndex = 0;

  bool get isLoading => _isLoading;
  int get bottomNavIndex => _bottomNavIndex;

  final List<Map<String, String>> history = const [
    {
      'title': 'Elektr to\'lovi',
      'amount': '-120 000 so\'m',
      'date': '11 Apr 2026',
      'status': 'Bajarildi',
    },
    {
      'title': 'Internet to\'lovi',
      'amount': '-89 000 so\'m',
      'date': '10 Apr 2026',
      'status': 'Bajarildi',
    },
    {
      'title': 'Telefon to\'lovi',
      'amount': '-45 000 so\'m',
      'date': '9 Apr 2026',
      'status': 'Bajarildi',
    },
  ];

  void setLoading(bool value) {
    if (_isLoading == value) return;
    _isLoading = value;
    notifyListeners();
  }

  void setBottomNavIndex(int index) {
    if (_bottomNavIndex == index) return;
    _bottomNavIndex = index;
    notifyListeners();
  }
}
