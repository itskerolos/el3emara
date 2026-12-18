import 'package:el3emara/core/widgets/app_logo.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:el3emara/main.dart';

void main() {
  testWidgets('Startup and phone validation', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(Brand), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    final button = find.text('متابعة');
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.text('اكتب رقم موبايل مصري من ١١ رقم'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), '٠١٠٠٠٠٠٠٠٠٠');
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.text('صيغة الرقم صحيحة'), findsOneWidget);
  });
}
