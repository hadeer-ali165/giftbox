import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gift_box/app.dart';

void main() {
  testWidgets('Login screen is the default entry point',
      (WidgetTester tester) async {
    await tester.pumpWidget(const GiftBoxApp());
    await tester.pumpAndSettle();

    expect(find.text('تسجيل الدخول'), findsOneWidget);
    expect(find.text('دخول الأب'), findsOneWidget);
  });

  testWidgets('Child login tab shows empty username field',
      (WidgetTester tester) async {
    await tester.pumpWidget(const GiftBoxApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('الطفل'));
    await tester.pumpAndSettle();

    final usernameField = tester.widget<TextField>(
      find.byType(TextField).first,
    );
    expect(usernameField.controller?.text, isEmpty);
  });

  testWidgets('Parent login tab shows empty email field',
      (WidgetTester tester) async {
    await tester.pumpWidget(const GiftBoxApp());
    await tester.pumpAndSettle();

    final emailField = tester.widget<TextField>(
      find.byType(TextField).first,
    );
    expect(emailField.controller?.text, isEmpty);
  });
}
