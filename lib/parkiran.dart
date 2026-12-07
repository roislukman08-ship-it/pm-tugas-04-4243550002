import 'dart:async';

import 'kendaraan.dart';

/// Dilempar saat kendaraan masuk tetapi kapasitas sudah habis.
class ParkirPenuh implements Exception {
  final int kapasitas;
  ParkirPenuh(this.kapasitas);

  @override
  String toString() => 'Ditolak: Parkiran penuh (kapasitas $kapasitas)';
}

/// Dilempar saat kendaraan yang akan keluar tidak ada di parkiran.
class KendaraanTidakDitemukan implements Exception {
  final String plat;
  KendaraanTidakDitemukan(this.plat);

  @override
  String toString() => 'Kendaraan $plat tidak ditemukan di parkiran';
}

class Parkiran {
  final int kapasitas;
  final List<Kendaraan> _kendaraan = []; // privat: hanya diubah lewat masuk/keluar
  int _pendapatan = 0;
  final _kejadian = StreamController<String>.broadcast();

  Parkiran(this.kapasitas);

  Stream<String> get kejadian => _kejadian.stream;
  int get sisa => kapasitas - _kendaraan.length;
  int get pendapatan => _pendapatan;

  /// Palang masuk disimulasikan dengan Future.delayed.
  Future<void> masuk(Kendaraan k) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (sisa <= 0) throw ParkirPenuh(kapasitas);
    _kendaraan.add(k);
    _kejadian.add('MASUK $k (sisa $sisa)');
  }

  /// Palang keluar disimulasikan dengan Future.delayed; mengembalikan biaya.
  Future<int> keluar(String plat, DateTime waktuKeluar) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final k = _kendaraan.where((x) => x.plat == plat).firstOrNull;
    if (k == null) throw KendaraanTidakDitemukan(plat);
    final bayar = k.biaya(waktuKeluar);
    _kendaraan.remove(k);
    _pendapatan += bayar;
    _kejadian.add('KELUAR $k bayar Rp$bayar');
    return bayar;
  }

  Future<void> tutup() => _kejadian.close();
}