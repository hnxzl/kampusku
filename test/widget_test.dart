import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kampusku/app_routes.dart';
import 'package:kampusku/main.dart';

void main() {
  testWidgets('beranda menampilkan daftar mata kuliah dan membuka detail', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KampusKuApp());

    expect(find.text('Mata Kuliah'), findsOneWidget);
    expect(find.text('Pemrograman Mobile II'), findsOneWidget);
    expect(find.text('Basis Data Lanjut'), findsOneWidget);
    expect(find.text('Rekayasa Perangkat Lunak'), findsOneWidget);

    await tester.tap(find.text('Pemrograman Mobile II'));
    await tester.pumpAndSettle();

    expect(find.text('IF-024'), findsOneWidget);
    expect(find.text('Sutani, S.T., M.T. · 3 SKS'), findsOneWidget);
    expect(
      find.text('Belum ada tugas untuk mata kuliah ini.'),
      findsOneWidget,
    );
  });

  testWidgets('tambah tugas Kuis 1 dan validasi judul kosong', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KampusKuApp());

    await tester.tap(find.text('Pemrograman Mobile II'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FloatingActionButton, 'Tugas'));
    await tester.pumpAndSettle();
    expect(find.text('Tugas IF-024'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '   ');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();
    expect(find.text('Tugas IF-024'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Kuis 1');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Kuis 1'), findsOneWidget);
    expect(find.text('Tugas "Kuis 1" ditambahkan'), findsOneWidget);
  });

  testWidgets(
    'popscope form kosong langsung keluar dan form terisi tampilkan dialog Batal dan Buang',
    (WidgetTester tester) async {
      await tester.pumpWidget(const KampusKuApp());

      await tester.tap(find.text('Pemrograman Mobile II'));
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(FloatingActionButton, 'Tugas'));
      await tester.pumpAndSettle();

      // Form kosong: kembali langsung keluar tanpa dialog.
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Buang perubahan?'), findsNothing);
      expect(find.text('IF-024'), findsOneWidget);

      // Form terisi: kembali memunculkan dialog konfirmasi.
      await tester.tap(find.widgetWithText(FloatingActionButton, 'Tugas'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'Draft');
      await tester.pump();

      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Buang perubahan?'), findsOneWidget);
      expect(
        find.text('Tugas yang sedang diketik belum disimpan.'),
        findsOneWidget,
      );

      // Pilih Batal: tetap di form dan ketikan masih ada.
      await tester.tap(find.text('Batal'));
      await tester.pumpAndSettle();
      expect(find.text('Tugas IF-024'), findsOneWidget);
      expect(find.text('Draft'), findsOneWidget);

      // Tekan kembali lagi lalu pilih Buang: keluar tanpa menambah tugas.
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Buang perubahan?'), findsOneWidget);

      await tester.tap(find.text('Buang'));
      await tester.pumpAndSettle();
      expect(find.text('IF-024'), findsOneWidget);
      expect(find.text('Draft'), findsNothing);
    },
  );

  testWidgets(
    'tombol uji rute salah dan argumen detail tidak valid tampilkan halaman error',
    (WidgetTester tester) async {
      await tester.pumpWidget(const KampusKuApp());

      await tester.tap(find.byTooltip('Uji rute salah'));
      await tester.pumpAndSettle();

      expect(find.text('Terjadi kesalahan'), findsOneWidget);
      expect(find.text('Halaman /salah tidak ditemukan'), findsOneWidget);

      // Cek argumen bukan Matkul pada rute detail.
      await tester.pumpWidget(
        MaterialApp(
          onGenerateRoute: AppRoutes.generate,
          home: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => Navigator.pushNamed(
                context,
                AppRoutes.detail,
                arguments: 'bukan-matkul',
              ),
              child: const Text('Buka'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Buka'));
      await tester.pumpAndSettle();

      expect(find.text('Terjadi kesalahan'), findsOneWidget);
      expect(find.textContaining('harus Matkul'), findsOneWidget);
    },
  );
}
