import 'package:aam_financial_flutter/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AAM Financial benefit flow renders main tabs', (tester) async {
    await tester.pumpWidget(const AamFinancialApp());

    expect(find.text('สิทธิ์ของฉัน'), findsOneWidget);
    expect(find.text('รับสิทธิ์เพิ่ม'), findsOneWidget);
    expect(find.text('พร้อมใช้'), findsOneWidget);
    expect(find.text('AAM Financial privileges'), findsOneWidget);
  });
}
