
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:siap_generus/app.dart';
import 'package:siap_generus/firebase_options.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'E2E: Login Demo sampai membuka data Absensi',
    (WidgetTester tester) async {
      // Inisialisasi Firebase
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      // Membuka aplikasi
      await tester.pumpWidget(const SiapGenerusApp());
      await tester.pumpAndSettle();

      // Memastikan halaman login tampil
      expect(find.text('SIAP-GENERUS'), findsOneWidget);
      expect(find.text('Login'), findsOneWidget);

      // Login menggunakan kredensial demo bawaan aplikasi
      await tester.tap(find.text('Login'));
      await tester.pumpAndSettle();

      // Memastikan Dashboard tampil
      expect(find.text('Fitur Utama'), findsOneWidget);

      // Membuka fitur Absensi
      final absensiButton = find.text('Absensi');
      expect(absensiButton, findsOneWidget);

      await tester.tap(absensiButton);
      await tester.pumpAndSettle();

      // Memastikan halaman Absensi terbuka
      expect(find.text('Presensi & Absensi'), findsOneWidget);

      // Menunggu hasil pemuatan data Firestore
      var dataLoaded = false;

      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(seconds: 1));

        if (find.text('Pilih Pertemuan:').evaluate().isNotEmpty ||
            find.text(
              'Belum ada pertemuan. Tambahkan pertemuan terlebih dahulu.',
            ).evaluate().isNotEmpty ||
            find.text(
              'Belum ada data Generus. Tambahkan Generus terlebih dahulu.',
            ).evaluate().isNotEmpty) {
          dataLoaded = true;
          break;
        }
      }

      expect(
        dataLoaded,
        isTrue,
        reason: 'Halaman Absensi belum menampilkan hasil pemuatan data.',
      );
    },
  );
}
