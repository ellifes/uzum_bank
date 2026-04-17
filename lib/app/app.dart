import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

import '../common/theme/app_theme.dart';
import 'routes.dart';

class _NoOverscrollBehavior extends MaterialScrollBehavior {
  const _NoOverscrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const ClampingScrollPhysics();
  }

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}

class TolovTizimiApp extends StatelessWidget {
  const TolovTizimiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Uzum Bank',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      scrollBehavior: const _NoOverscrollBehavior(),
      initialRoute: AppRoutes.login,
      routes: AppRoutes.routes,
      builder: (context, child) {
        if (!kIsWeb) return child ?? const SizedBox.shrink();

        return Container(
          color: const Color(0xFF05080F),
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: child ?? const SizedBox.shrink(),
          ),
        );
      },
    );
  }
}
