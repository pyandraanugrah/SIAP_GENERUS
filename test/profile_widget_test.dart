
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:siap_generus/data/dummy_data.dart';
import 'package:siap_generus/features/profil/profil_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'demo_teacher_name': 'Muhammad Heisal Alfarizi',
    });

    final store = DummyDataStore.instance;
    await store.loadProfileFromStorage();
  });

  testWidgets(
    'pengajar dapat mengubah nama profil dan menyimpannya',
    (WidgetTester tester) async {
      final store = DummyDataStore.instance;

      await tester.pumpWidget(
        const MaterialApp(
          home: ProfilScreen(),
        ),
      );

      await tester.pumpAndSettle();

      // Memastikan nama awal tampil
      expect(
        find.text('Muhammad Heisal Alfarizi'),
        findsOneWidget,
      );

      // Membuka pengaturan akun
      await tester.tap(find.byIcon(Icons.settings_outlined));
      await tester.pumpAndSettle();

      expect(find.text('Pengaturan Akun'), findsOneWidget);

      // Memilih Edit Profil
      await tester.tap(find.text('Edit Profil'));
      await tester.pumpAndSettle();

      expect(find.text('Nama Lengkap'), findsOneWidget);

      // Mengubah nama pengajar
      await tester.enterText(
        find.byType(TextField).first,
        'Ust. Pengajar Baru',
      );

      // Menyimpan perubahan
      await tester.tap(find.widgetWithText(
        ElevatedButton,
        'Simpan',
      ));

      await tester.pumpAndSettle();

      // Memastikan nama pada halaman berubah
      expect(find.text('Ust. Pengajar Baru'), findsOneWidget);

      // Memastikan data tersimpan
      final prefs = await SharedPreferences.getInstance();

      expect(
        prefs.getString('demo_teacher_name'),
        'Ust. Pengajar Baru',
      );

      expect(
        store.teacherName,
        'Ust. Pengajar Baru',
      );
    },
  );
}
