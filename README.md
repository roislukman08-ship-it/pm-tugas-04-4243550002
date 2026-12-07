# Tugas Rutin 4 Pemrograman Mobile: Sistem Parkir Kampus (Console)

## Identitas

- Nama: Muhammad Rois Lukman Damanik
- NIM: 4243550002
- Kelas: PSIK 24 C

## Deskripsi Singkat

Program ini mensimulasikan sistem parkir di area kampus FMIPA lewat console. Kendaraan masuk dan keluar melalui palang otomatis yang disimulasikan dengan `Future.delayed`. Biaya dihitung per jam sesuai jenis kendaraan, dan setiap kejadian masuk atau keluar dikirim lewat `Stream` untuk ditampilkan di layar pos jaga.

Tarif per jam (dibulatkan ke atas, minimal 1 jam):

| Jenis kendaraan | Tarif per jam |
|---|---|
| Motor | Rp2.000 |
| Mobil | Rp5.000 |
| Truk | Rp10.000 |
| Mobil (member) | Rp2.500 (diskon 50% dari tarif mobil) |

## Struktur Proyek

```
bin/pm_tugas_04_4243550002.dart   program utama (main)
lib/kendaraan.dart                Kendaraan, Motor, Mobil, Truk, MobilMember, mixin Berlangganan
lib/parkiran.dart                 Parkiran, ParkirPenuh, KendaraanTidakDitemukan
screenshot/keluaran.png           tangkapan layar keluaran program
```

## Diagram Kelas

```mermaid
classDiagram
    class Kendaraan {
        <<abstract>>
        +String plat
        +DateTime waktuMasuk
        +String jenis
        +int tarifPerJam
        +biaya(DateTime keluar) int
    }
    class Motor
    class Mobil
    class Truk
    class MobilMember
    class Berlangganan {
        <<mixin>>
        +double diskon
        +biaya(DateTime keluar) int
    }
    class Parkiran {
        +int kapasitas
        -List~Kendaraan~ _kendaraan
        -int _pendapatan
        +int sisa
        +int pendapatan
        +Stream~String~ kejadian
        +masuk(Kendaraan k) Future~void~
        +keluar(String plat, DateTime waktuKeluar) Future~int~
        +tutup() Future~void~
    }
    class ParkirPenuh

    Kendaraan <|-- Motor
    Kendaraan <|-- Mobil
    Kendaraan <|-- Truk
    Mobil <|-- MobilMember
    Berlangganan <.. MobilMember : with
    Parkiran o-- Kendaraan
    Parkiran ..> ParkirPenuh : throws
```

## Keluaran Program

![Keluaran program](screenshot/keluaran.png)

## Penjelasan (enkapsulasi, polimorfisme, async)

**Enkapsulasi.** Pada kelas `Parkiran`, daftar kendaraan (`_kendaraan`) dan total pendapatan (`_pendapatan`) dibuat privat dengan awalan garis bawah, sehingga kode dari luar berkas tidak bisa mengubahnya langsung. Data hanya dibaca lewat getter `sisa` dan `pendapatan`, sedangkan perubahan hanya lewat method `masuk()` dan `keluar()`. Dengan begitu batas kapasitas selalu dicek sebelum kendaraan diterima.

**Polimorfisme.** Di `main`, satu `List<Kendaraan>` menampung `Motor`, `Mobil`, `MobilMember`, dan `Truk`. Ketika `biaya()` dipanggil, Dart menjalankan versi milik objek aslinya, jadi tiap jenis memakai tarif per jamnya sendiri. `MobilMember` memakai `biaya()` dari mixin `Berlangganan` sehingga mendapat diskon 50%.

**Async.** Method `masuk()` dan `keluar()` mengembalikan `Future` dan memakai `Future.delayed` untuk meniru palang otomatis. Keduanya dipanggil dengan `await` di `main`, sehingga program menunggu palang selesai tanpa memblokir event loop. Setiap kejadian dikirim lewat `StreamController.broadcast()` dan ditampilkan oleh listener `parkiran.kejadian.listen(print)`.


## Pernyataan Penggunaan AI

Dalam mengerjakan tugas ini saya dibantu Claude untuk merancang struktur kelas, menulis kode awal, dan menyusun draf README. Setelah itu kode saya jalankan sendiri, saya periksa dengan `dart analyze` sampai tidak ada masalah, dan keluarannya saya cocokkan dengan contoh di modul. Saya juga mempelajari isi kodenya supaya bisa menjelaskannya sendiri.

## Cara Menjalankan

```
dart pub get
dart run
dart analyze
```