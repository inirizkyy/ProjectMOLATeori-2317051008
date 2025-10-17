import 'package:flutter_test/flutter_test.dart';
import 'package:sayangbarang/main.dart'; // pastikan nama project sesuai pubspec.yaml

void main() {
  testWidgets('Splash screen menampilkan teks SayangBarang', (WidgetTester tester) async {
    // Jalankan aplikasi utama
    await tester.pumpWidget(const SayangBarangApp());

    // Periksa apakah teks "SayangBarang" muncul di splash screen
    expect(find.text('SayangBarang'), findsOneWidget);
  });

  testWidgets('Navigasi dari splash ke login berjalan lancar', (WidgetTester tester) async {
    // Jalankan aplikasi
    await tester.pumpWidget(const SayangBarangApp());

    // Jalankan durasi splash selama 3 detik (sesuai SplashScreen)
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Pastikan teks tombol di halaman login muncul
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Belum punya akun? Daftar'), findsOneWidget);
  });
}
