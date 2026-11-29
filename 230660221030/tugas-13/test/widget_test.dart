
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pustakaku/halaman_aplikasi.dart';

void main() {
  testWidgets('Halaman katalog PustakaKu tampil', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HalamanKatalog(),
      ),
    );

    expect(find.text('PustakaKu'), findsOneWidget);
    expect(find.text('Selamat Datang di PustakaKu'), findsOneWidget);
    expect(
      find.text('Temukan buku yang ingin kamu baca hari ini.'),
      findsOneWidget,
    );
    expect(find.text('Katalog Buku'), findsOneWidget);
    expect(find.text('Total Buku'), findsOneWidget);
    expect(find.text('Tersedia'), findsWidgets);
  });
}
