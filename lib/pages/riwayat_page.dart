import 'package:flutter/material.dart';
import '../models/riwayat.dart';

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Perhitungan')),
      body: daftarRiwayat.isEmpty
          ? const Center(child: Text('Belum ada riwayat'))
          : ListView.builder(
              itemCount: daftarRiwayat.length,
              itemBuilder: (context, i) {
                final r = daftarRiwayat[i];
                return ListTile(
                  leading: const Icon(Icons.calculate),
                  title: Text(r.jenis),
                  subtitle: Text(
                    '${r.waktu.day}/${r.waktu.month}/${r.waktu.year} '
                    '${r.waktu.hour}:${r.waktu.minute.toString().padLeft(2, '0')}',
                  ),
                  trailing: Text('Rp ${r.zakat.toStringAsFixed(0)}'),
                );
              },
            ),
    );
  }
}