import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/riwayat.dart';
import '../services/zakat_service.dart';
import '../utils/format.dart';
import '../utils/validator.dart';
import '../warna.dart';

class InputPage extends StatefulWidget {
  final String jenis;
  const InputPage({super.key, required this.jenis});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  final _formKey = GlobalKey<FormState>();
  final _nilaiC = TextEditingController();
  final _hargaC = TextEditingController(text: '2.500.000'); // harga emas/gram
  double? _hasil;

  bool get _isFidyah => widget.jenis == 'Fidyah';
  bool get _isEmas => widget.jenis == 'Zakat Emas';
  bool get _isPenghasilan => !_isFidyah && !_isEmas;

  String get _label => _isFidyah
      ? 'Jumlah hari tidak puasa'
      : _isEmas
          ? 'Berat emas (gram)'
          : 'Penghasilan per bulan';

  IconData get _ikon => _isFidyah
      ? Icons.calendar_month_rounded
      : _isEmas
          ? Icons.diamond_rounded
          : Icons.account_balance_wallet_rounded;

  // Penghasilan pakai titik ribuan, gram dan hari cukup angka biasa
  List<TextInputFormatter> get _formatterNilai =>
      _isPenghasilan
          ? [RibuanFormatter()]
          : [FilteringTextInputFormatter.digitsOnly];

  void _hitung() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();

    final nilai = parseAngka(_nilaiC.text)!;
    final hargaEmas = parseAngka(_hargaC.text) ?? 0;
    double zakat;

    if (_isFidyah) {
      zakat = ZakatService.hitungFidyah(nilai);
    } else if (_isEmas) {
      zakat = ZakatService.hitungEmas(nilai, hargaEmas);
    } else {
      zakat = ZakatService.hitungPenghasilan(nilai, hargaEmas);
    }

    setState(() => _hasil = zakat);
    daftarRiwayat.insert(
      0,
      Riwayat(widget.jenis, nilai, zakat, DateTime.now()),
    );
  }

  InputDecoration _dekorasi(String label, IconData ikon, {String? prefix}) {
    return InputDecoration(
      labelText: label,
      prefixText: prefix,
      prefixIcon: Icon(ikon, color: Warna.ungu),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Warna.ungu.withValues(alpha: 0.2)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Warna.oranye, width: 2),
      ),
    );
  }

  @override
  void dispose() {
    _nilaiC.dispose();
    _hargaC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.jenis)),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // ===== IKON ATAS =====
              Center(
                child: Container(
                  width: 84,
                  height: 84,
                  decoration: const BoxDecoration(
                    color: Warna.krem,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(_ikon, color: Warna.ungu, size: 44),
                ),
              ),
              const SizedBox(height: 24),

              // ===== INPUT UTAMA =====
              TextFormField(
                controller: _nilaiC,
                keyboardType: TextInputType.number,
                inputFormatters: _formatterNilai,
                decoration: _dekorasi(
                  _label,
                  _ikon,
                  prefix: _isPenghasilan ? 'Rp ' : null,
                ),
                validator: validasiAngka,
              ),

              // ===== HARGA EMAS (tidak untuk fidyah) =====
              if (!_isFidyah) ...[
                const SizedBox(height: 16),
                TextFormField(
                  controller: _hargaC,
                  keyboardType: TextInputType.number,
                  inputFormatters: [RibuanFormatter()],
                  decoration: _dekorasi(
                    'Harga emas per gram',
                    Icons.sell_rounded,
                    prefix: 'Rp ',
                  ),
                  validator: validasiAngka,
                ),
              ],

              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _hitung,
                child: const Text('Hitung Zakat'),
              ),
              const SizedBox(height: 24),

              // ===== HASIL =====
              if (_hasil != null)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Warna.ungu, Warna.unguMuda],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Warna.ungu.withValues(alpha: 0.25),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: _hasil == 0
                      ? const Text(
                          'Belum mencapai nisab, tidak wajib zakat.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        )
                      : Column(
                          children: [
                            const Text(
                              'Zakat yang harus dibayar',
                              style: TextStyle(color: Warna.krem),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              formatRupiah(_hasil!),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}