import 'package:flutter/material.dart';
import '../warna.dart';
import 'input_page.dart';

class JenisZakat {
  final String nama;
  final String deskripsi;
  final IconData ikon;

  const JenisZakat(this.nama, this.deskripsi, this.ikon);
}

class PilihJenisPage extends StatelessWidget {
  const PilihJenisPage({super.key});

  @override
  Widget build(BuildContext context) {
    final daftar = [
      const JenisZakat(
        'Zakat Penghasilan',
        'Hitung zakat dari gaji atau pendapatan bulananmu',
        Icons.account_balance_wallet_rounded,
      ),
      const JenisZakat(
        'Zakat Emas',
        'Hitung zakat dari emas yang kamu simpan',
        Icons.diamond_rounded,
      ),
      const JenisZakat(
        'Fidyah',
        'Hitung fidyah untuk puasa yang ditinggalkan',
        Icons.restaurant_rounded,
      ),
    ];

    return Scaffold(
      body: Column(
        children: [
          // ===== HEADER =====
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Warna.ungu, Warna.unguMuda],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 12, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.history_rounded,
                            color: Warna.krem,
                            size: 28,
                          ),
                          onPressed: () =>
                              Navigator.pushNamed(context, '/riwayat'),
                        ),
                      ],
                    ),
                    const Text(
                      'Assalamualaikum 👋',
                      style: TextStyle(
                        color: Warna.krem,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Kalkulator Zakat',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Pilih jenis perhitungan di bawah ini',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ===== DAFTAR JENIS =====
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: daftar.length,
              itemBuilder: (context, i) {
                final j = daftar[i];
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Warna.ungu.withValues(alpha: 0.10),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => InputPage(jenis: j.nama),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 58,
                              height: 58,
                              decoration: const BoxDecoration(
                                color: Warna.krem,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(j.ikon, color: Warna.ungu, size: 30),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    j.nama,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Warna.teks,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    j.deskripsi,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 16,
                              color: Warna.oranye,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}