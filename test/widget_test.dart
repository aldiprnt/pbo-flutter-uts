import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:uts_pbo_aldi/main.dart';

void main() {
  testWidgets('student form renders actions and saves data', (WidgetTester tester) async {
    await tester.pumpWidget(const StudentApp());

    expect(find.text('Manajemen Data Mahasiswa'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'NIM'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Nama'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Jurusan'), findsOneWidget);
    expect(find.text('Simpan'), findsOneWidget);
    expect(find.text('Hapus'), findsOneWidget);
    expect(find.text('Tampil'), findsOneWidget);
    expect(find.text('Keluar'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'NIM'), '123');
    await tester.enterText(find.widgetWithText(TextField, 'Nama'), 'Aldi');
    await tester.enterText(find.widgetWithText(TextField, 'Jurusan'), 'Informatika');
    await tester.tap(find.text('Simpan'));
    await tester.pump();

    expect(find.text('Aldi'), findsOneWidget);
    expect(find.text('NIM: 123'), findsOneWidget);
    expect(find.text('Jurusan: Informatika'), findsOneWidget);
  });
}