import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:termux_academy/main.dart';

void main() {
  testWidgets('shows Persian academy dashboard and learning categories', (tester) async {
    await tester.pumpWidget(const TermuxAcademyApp());

    expect(find.text('آکادمی ترموکس'), findsOneWidget);
    expect(find.text('از صفر تا تسلط بر Termux'), findsOneWidget);
    expect(find.text('مسیرهای یادگیری'), findsOneWidget);
    expect(find.text('دستورات لینوکس'), findsOneWidget);
    expect(find.text('برنامه‌نویسی Python'), findsOneWidget);
  });

  testWidgets('opens searchable script library and filters commands', (tester) async {
    await tester.pumpWidget(const TermuxAcademyApp());

    await tester.tap(find.text('اسکریپت‌ها'));
    await tester.pumpAndSettle();

    expect(find.text('کتابخانه دستورات'), findsOneWidget);
    expect(find.text('به‌روزرسانی فهرست بسته‌ها'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'curl');
    await tester.pumpAndSettle();

    expect(find.text('بررسی اتصال اینترنت'), findsOneWidget);
    expect(find.text('به‌روزرسانی فهرست بسته‌ها'), findsNothing);
  });
}
