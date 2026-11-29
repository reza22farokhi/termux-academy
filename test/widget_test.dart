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
}
