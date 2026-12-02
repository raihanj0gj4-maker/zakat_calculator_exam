import 'package:flutter/services.dart';

/// Ubah angka jadi teks ber-titik ribuan. Contoh: 1250000 -> "1.250.000"
String formatAngka(String teks) {
  final bersih = teks.replaceAll(RegExp(r'[^0-9]'), '');
  final buffer = StringBuffer();
  for (var i = 0; i < bersih.length; i++) {
    if (i > 0 && (bersih.length - i) % 3 == 0) buffer.write('.');
    buffer.write(bersih[i]);
  }
  return buffer.toString();
}

/// Contoh: 1250000 -> "Rp 1.250.000"
String formatRupiah(double nilai) {
  return 'Rp ${formatAngka(nilai.round().toString())}';
}

/// Kebalikan formatAngka. Contoh: "1.250.000" -> 1250000
double? parseAngka(String teks) {
  return double.tryParse(teks.replaceAll('.', ''));
}

/// Dipasang di TextField supaya titik ribuan muncul otomatis saat mengetik
class RibuanFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final hasil = formatAngka(newValue.text);
    return TextEditingValue(
      text: hasil,
      selection: TextSelection.collapsed(offset: hasil.length),
    );
  }
}