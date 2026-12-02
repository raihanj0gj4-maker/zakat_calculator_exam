class Riwayat {
  final String jenis;
  final double nilai;
  final double zakat;
  final DateTime waktu;

  Riwayat(this.jenis, this.nilai, this.zakat, this.waktu);
}

// Penyimpanan sederhana di memori
final List<Riwayat> daftarRiwayat = [];