import 'package:pm_tugas_04_4243550002/kendaraan.dart';
import 'package:pm_tugas_04_4243550002/parkiran.dart';

Future<void> main() async {
  final parkiran = Parkiran(3);

  // Listener layar pos jaga: menampilkan setiap kejadian dari Stream.
  parkiran.kejadian.listen(print);

  final masuk = DateTime(2026, 12, 7, 8, 0);
  final keluar = DateTime(2026, 12, 7, 11, 0); // 3 jam kemudian

  // Polimorfisme: satu List berisi berbagai jenis kendaraan.
  final List<Kendaraan> antrean = [
    Motor('BK 1234 AB', masuk),
    Mobil('BK 88 UN', masuk),
    MobilMember('BK 7 MIPA', masuk),
    Truk('BK 9 XYZ', masuk), // akan ditolak karena parkiran penuh
  ];

  final parkir = <Kendaraan>[];
  for (final k in antrean) {
    try {
      await parkiran.masuk(k);
      parkir.add(k);
    } on ParkirPenuh catch (e) {
      print(e);
    }
  }

  for (final k in parkir) {
    await parkiran.keluar(k.plat, keluar);
  }

  await parkiran.tutup();
  print('Pendapatan: Rp${parkiran.pendapatan}');
}