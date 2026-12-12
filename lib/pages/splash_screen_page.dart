// Mengimpor pustaka kontrol waktu dan timer asinkron bawaan bahasa Dart
import 'dart:async';

// Mengimpor pustaka antarmuka Material Design utama Flutter
import 'package:flutter/material.dart';

// Mengimpor halaman navigasi utama (MainNavigationPage) sebagai tujuan perpindahan layar
import 'main_navigation_page.dart';

// Komponen/Widget SplashScreenPage turunan StatefulWidget: Mengelola status timer hitung mundur
class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

// Kelas pengelola state, timer asinkron, dan logika navigasi Splash Screen
class _SplashScreenPageState extends State<SplashScreenPage> {
  // --- DEKLARASI VARIABEL STATE & TIMER ---
  // Deklarasi variabel durasi hitung mundur dalam satuan detik (Nilai awal: 5 detik)
  int _durasiDetik = 10; // Mengubah durasi hitung mundur menjadi 10 detik penuh
  // Deklarasi variabel objek timer asinkron (Nullable '?' karena belum dibuat saat kelas diinisialisasi)
  Timer? _timer;

  // Method initState: Siklus hidup (lifecycle) yang dieksekusi otomatis satu kali saat widget pertama dipasang
  @override
  void initState() {
    super.initState();
    // Memulai fungsi penghitung waktu mundur otomatis saat layar splash screen terbuka
    _mulaiHitungMundur();
  }

  // --- FUNGSI LOGIKA HITUNG MUNDUR & NAVIGASI OTOMATIS ---
  void _mulaiHitungMundur() {
    // KONTROL PERULANGAN WAKTU ASINKRON: Mengeksekusi fungsi callback setiap interval 1 detik secara berulang
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      // --- KONTROL PERCABANGAN LOGIKA EVALUASI TIMER ---
      // Percabangan Kondisi 1: Jika waktu durasi masih lebih besar dari 1 detik
      if (_durasiDetik > 1) {
        // KONTROL LOGIKA STATE MANAGEMENT: Mengurangi angka durasi dan memperbarui angka di layar
        setState(() {
          _durasiDetik--; // Operasi decrement (mengurangi nilai variabel _durasiDetik sebanyak 1)
        });
      }
      // Percabangan Kondisi 2: Jika waktu durasi telah habis (mencapai angka 1 / selesai)
      else {
        _timer?.cancel(); // Menghentikan perulangan objek timer agar tidak berjalan lagi
        // KONTROL PERCABANGAN KEAMANAN WIDGET TREE (SAFETY CHECK):
        // Memastikan widget masih terpasang di memori sebelum memicu navigasi agar tidak menyebabkan error crash
        if (!mounted) return;
        // LOGIKA NAVIGASI PERPINDAHAN HALAMAN SATU ARAH:
        // Mengganti layar Splash Screen dengan MainNavigationPage menggunakan Navigator.pushReplacement()
        // agar pengguna tidak dapat menekan tombol kembali (Back) untuk kembali ke Splash Screen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MainNavigationPage()),
        );
      }
    });
  }

  // Method dispose: Siklus hidup (lifecycle) pembersihan memori saat widget dihancurkan dari memori
  @override
  void dispose() {
    // PEMBERSIHAN SUMBER DAYA (RESOURCE CLEANUP): Mematikan timer untuk mencegah kebocoran memori (memory leak)
    _timer?.cancel();
    super.dispose();
  }

  // Method build: Merender tata letak visual halaman pembuka Splash Screen
  @override
  Widget build(BuildContext context) {
    // Komponen/Widget Scaffold: Layar penuh dengan latar belakang warna biru navy seragam kasir
    return Scaffold(
      backgroundColor: const Color(
        0xFFEA580C,
      ), // Deklarasi warna latar belakang: Orange Hangat
      // Komponen/Widget Center: Memposisikan seluruh komponen tepat di tengah layar secara vertikal & horizontal
      body: Center(
        // Komponen/Widget Column: Menyusun logo, judul, indikator putar, dan timer secara vertikal
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center, // Perataan tengah vertikal
          children: [
            // =====================================================================
            // BAGIAN 1: LOGO APLIKASI SMART KASIR NASI KEPAL BERELEVASI
            // =====================================================================
            // Komponen/Widget Container: Wadah lingkaran putih dengan bayangan elevasi
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle, // Bentuk wadah bulat/lingkaran sempurna
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(
                      alpha: 0.25,
                    ), // Bayangan hitam semi-transparan
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const SizedBox(
                width: 72,
                height: 72,
                child: CustomPaint(
                  painter: _NasiKepalLogoPainter(),
                ),
              ),
            ),
            const SizedBox(height: 24), // Jarak pemisah vertikal 24 piksel
            // =====================================================================
            // BAGIAN 2: IDENTITAS & TAGLINE PRODUK DIGITAL
            // =====================================================================
            // Komponen/Widget Text: Nama aplikasi dengan penataan huruf profesional
            const Text(
              'Smart Kasir Nasi Kepal',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.0, // Jarak renggang antar huruf modern
              ),
            ),
            const SizedBox(height: 6), // Jarak spasi 6 piksel
            // Komponen/Widget Text: Slogan deskripsi aplikasi
            const Text(
              'Aplikasi Kasir Point of Sale Digital',
              style: TextStyle(fontSize: 13, color: Colors.white70),
            ),
            const SizedBox(height: 36), // Jarak spasi 36 piksel
            // =====================================================================
            // BAGIAN 3: INDIKATOR LOADING ANIMATIF & TEKS TIMER DINAMIS
            // =====================================================================
            // Komponen/Widget SizedBox: Membatasi dimensi lingkaran indikator putar (28 x 28 dp)
            const SizedBox(
              width: 28,
              height: 28,
              // Komponen/Widget CircularProgressIndicator: Animasi putaran loading standar Material 3
              child: CircularProgressIndicator(
                color: Color(0xFFD95D39), // Warna indikator putar: Terracotta hangat
                strokeWidth: 3, // Ketebalan garis putaran 3 piksel
              ),
            ),
            const SizedBox(height: 14), // Jarak spasi 14 piksel
            // Komponen/Widget Text: Menampilkan status hitung mundur secara reaktif dari variabel _durasiDetik
            Text(
              'Menyiapkan sistem Nasi Kepal ($_durasiDetik detik)...',
              style: const TextStyle(fontSize: 12, color: Colors.white70),
            ),
            const SizedBox(height: 40), // Jarak pemisah ke footer
            // Komponen/Widget Text: Catatan versi aplikasi
            const Text(
              'Versi 1.0.0 — Smart Kasir Nasi Kepal',
              style: TextStyle(fontSize: 11, color: Color(0xFFA7C4B5)),
            ),
          ],
        ),
      ),
    );
  }
}

/// CustomPainter untuk menggambar logo ikonik Nasi Kepal (Onigiri) dengan balutan nori
class _NasiKepalLogoPainter extends CustomPainter {
  const _NasiKepalLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Bentuk dasar nasi kepal segitiga membulat
    final ricePath = Path()
      ..moveTo(w * 0.5, h * 0.08)
      ..quadraticBezierTo(w * 0.65, h * 0.08, w * 0.88, h * 0.62)
      ..quadraticBezierTo(w * 0.96, h * 0.84, w * 0.78, h * 0.88)
      ..lineTo(w * 0.22, h * 0.88)
      ..quadraticBezierTo(w * 0.04, h * 0.84, w * 0.12, h * 0.62)
      ..quadraticBezierTo(w * 0.35, h * 0.08, w * 0.5, h * 0.08)
      ..close();

    final ricePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final riceBorder = Paint()
      ..color = const Color(0xFFD95D39)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;

    canvas.drawPath(ricePath, ricePaint);
    canvas.drawPath(ricePath, riceBorder);

    // Balutan rumput laut (Nori) di bagian bawah
    final noriPath = Path()
      ..moveTo(w * 0.28, h * 0.60)
      ..lineTo(w * 0.72, h * 0.60)
      ..lineTo(w * 0.76, h * 0.88)
      ..lineTo(w * 0.24, h * 0.88)
      ..close();

    final noriPaint = Paint()
      ..color = const Color(0xFF1E2A22)
      ..style = PaintingStyle.fill;
    canvas.drawPath(noriPath, noriPaint);

    // Aksen isian / wijen hangat di tengah atas
    final accentPaint = Paint()
      ..color = const Color(0xFFD95D39)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.5, h * 0.38), w * 0.06, accentPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
