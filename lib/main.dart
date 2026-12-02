import 'package:flutter/material.dart';
import 'warna.dart';
import 'pages/pilih_jenis_page.dart';
import 'pages/riwayat_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator Zakat',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Warna.ungu,
          primary: Warna.ungu,
          secondary: Warna.oranye,
        ),
        scaffoldBackgroundColor: Warna.latar,
        appBarTheme: const AppBarTheme(
          backgroundColor: Warna.ungu,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Warna.oranye,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const PilihJenisPage(),
        '/riwayat': (context) => const RiwayatPage(),
      },
    );
  }
}

// FILE: lib/main.dart

// BAGIAN 1 - Import
// import 'package:flutter/material.dart'; memanggil paket dasar Flutter yang berisi widget seperti MaterialApp, Scaffold, dan Text. Tiga import lainnya memanggil file buatan sendiri: warna.dart, pilih_jenis_page.dart, dan riwayat_page.dart. Tanpa import, file ini tidak mengenal class dari file lain.

// BAGIAN 2 - Fungsi main
// void main() => runApp(const MyApp()); adalah titik awal program. Dart selalu menjalankan main() lebih dulu. runApp menampilkan widget MyApp sebagai tampilan utama. Tanda => adalah cara singkat menulis fungsi satu baris.

// BAGIAN 3 - Class MyApp
// MyApp extends StatelessWidget artinya MyApp adalah widget yang tampilannya tetap. Fungsi build() dipanggil Flutter untuk menyusun tampilannya, dan hasilnya dikembalikan lewat return.

// BAGIAN 4 - MaterialApp
// MaterialApp adalah kerangka utama aplikasi. debugShowCheckedModeBanner: false menghilangkan pita DEBUG. title adalah nama aplikasi.

// BAGIAN 5 - Theme
// theme mengatur gaya yang berlaku untuk semua halaman sekaligus, jadi tidak perlu diatur satu-satu.
// - useMaterial3 memakai desain Material 3.
// - colorScheme membuat skema warna dari warna dasar ungu.
// - scaffoldBackgroundColor adalah warna latar semua halaman.
// - appBarTheme mengatur bar judul: berwarna ungu, teks putih, judul di tengah.
// - elevatedButtonTheme mengatur semua tombol: oranye, selebar layar, tinggi 52, sudut membulat 14, teks tebal ukuran 16.

// BAGIAN 6 - Routes
// initialRoute: '/' berarti halaman pertama yang dibuka adalah rute '/'. routes adalah peta nama ke halaman: '/' membuka PilihJenisPage dan '/riwayat' membuka RiwayatPage. Nama ini dipakai di Navigator.pushNamed.

