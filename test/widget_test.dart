import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_taxi_fare_app/main.dart';

void main() {
  testWidgets('Splash แล้วไปหน้า TaxiFareUi และเตือนเมื่อกรอกข้อมูลไม่ครบ',
      (WidgetTester tester) async {
    // ตั้งขนาดหน้าจอแบบมือถือ เพื่อให้เห็นปุ่มทั้งหมด
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const FlutterTaxiFareApp());

    // หน้า Splash
    expect(find.text('Taxi Fare Calculator'), findsOneWidget);

    // รอ 3 วินาทีให้ Splash เปลี่ยนหน้า
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // หน้า TaxiFareUi
    expect(find.text('Taxi Fare'), findsOneWidget);
    expect(find.text('0.00'), findsOneWidget);

    // กดคำนวณโดยไม่กรอกข้อมูล ต้องมีข้อความเตือน
    await tester.tap(find.text('คำนวณค่าโดยสาร'));
    await tester.pump();
    expect(find.text('กรุณากรอกข้อมูลให้ครบถ้วน'), findsOneWidget);
  });
}
