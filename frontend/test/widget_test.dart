import 'package:flutter_test/flutter_test.dart';

import 'package:ai_assistant_frontend/src/app.dart';

void main() {
  testWidgets('switches the onboarding language globally', (tester) async {
    await tester.pumpWidget(const App());
    expect(find.text('Your simple digital assistant'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    await tester.tap(find.text('English · EN'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('हिन्दी'));
    await tester.pumpAndSettle();
    expect(find.text('नमस्ते!'), findsOneWidget);

    await tester.tap(find.text('हिन्दी · HI'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('मराठी'));
    await tester.pumpAndSettle();
    expect(find.text('नमस्कार!'), findsOneWidget);
  });
}
