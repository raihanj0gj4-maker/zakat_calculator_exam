import 'format.dart';

/// Validasi input angka. Mengembalikan pesan error, atau null kalau valid.
String? validasiAngka(String? v) {
  if (v == null || v.trim().isEmpty) return 'Wajib diisi';
  final angka = parseAngka(v);
  if (angka == null) return 'Harus berupa angka';
  if (angka <= 0) return 'Harus lebih dari 0';
  return null;
}