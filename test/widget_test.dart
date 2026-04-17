import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:uzum_bank/app/app.dart';
import 'package:uzum_bank/state/app_state.dart';

void main() {
  testWidgets('Login screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AppState(),
        child: const TolovTizimiApp(),
      ),
    );

    expect(find.text('Uzum Bank'), findsOneWidget);
    expect(find.text('Kirish'), findsOneWidget);
  });
}
