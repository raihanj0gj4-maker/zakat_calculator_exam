/// Semua rumus perhitungan ada di sini, terpisah dari tampilan.
class ZakatService {
  static const double nisabEmasGram = 85;
  static const double tarifZakat = 0.025; // 2,5%
  static const double fidyahPerHari = 45000;

  static double hitungPenghasilan(double penghasilan, double hargaEmas) {
    final nisabBulanan = nisabEmasGram * hargaEmas / 12;
    return penghasilan >= nisabBulanan ? penghasilan * tarifZakat : 0;
  }

  static double hitungEmas(double gram, double hargaEmas) {
    return gram >= nisabEmasGram ? gram * hargaEmas * tarifZakat : 0;
  }

  static double hitungFidyah(double hari) {
    return hari * fidyahPerHari;
  }
}