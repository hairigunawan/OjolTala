import 'package:cloud_firestore/cloud_firestore.dart';

/// Model untuk koleksi: drivers/{uid}
///
/// Koleksi ini **hanya dibuat** saat user registrasi dengan role == "driver".
/// UID dokumen sama dengan UID dokumen di koleksi `users/`.
///
/// Skema Firestore:
/// ```
/// drivers/{uid}
/// ├── statusVerifikasi: "pending" | "terverifikasi" | "ditolak"
/// ├── noKTP: string | null
/// ├── noSIM: string | null
/// ├── kendaraan: map | null       ← lihat KendaraanModel
/// ├── saldo: number               ← saldo pendapatan dalam Rupiah
/// ├── totalOrder: number
/// └── zonaOperasi: string | null  ← ID zona (ref ke zones/{zoneId})
/// ```
///
/// Catatan: field seperti `nama`, `noHp`, `fotoProfil` tidak diduplikasi
/// di sini — ambil dari users/{uid} untuk menghindari data tidak konsisten.
class DriverModel {
  final String uid;

  /// Status verifikasi dokumen driver oleh admin.
  final StatusVerifikasi statusVerifikasi;

  /// Nomor KTP. Null sampai driver mengupload dokumen.
  final String? noKTP;

  /// Nomor SIM. Null sampai driver mengupload dokumen.
  final String? noSIM;

  /// Data kendaraan. Null sampai driver melengkapi profil.
  final KendaraanModel? kendaraan;

  /// Saldo pendapatan driver dalam Rupiah. Default: 0.
  final double saldo;

  /// Total order yang sudah diselesaikan. Default: 0.
  final int totalOrder;

  /// ID zona operasi driver (referensi ke zones/{zoneId}).
  /// Null jika belum memilih zona.
  final String? zonaOperasi;

  const DriverModel({
    required this.uid,
    this.statusVerifikasi = StatusVerifikasi.pending,
    this.noKTP,
    this.noSIM,
    this.kendaraan,
    this.saldo = 0,
    this.totalOrder = 0,
    this.zonaOperasi,
  });

  // ── Factory: initial document saat registrasi driver ──────────────────────

  /// Buat dokumen awal saat user baru daftar sebagai driver.
  /// Sesuai skema Firestore dengan semua nilai default.
  factory DriverModel.initial(String uid) => DriverModel(
        uid: uid,
        statusVerifikasi: StatusVerifikasi.pending,
        noKTP: null,
        noSIM: null,
        kendaraan: null,
        saldo: 0,
        totalOrder: 0,
        zonaOperasi: null,
      );

  // ── Firestore ──────────────────────────────────────────────────────────────

  factory DriverModel.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return DriverModel(
      uid: doc.id,
      statusVerifikasi: StatusVerifikasi.fromString(
        data['statusVerifikasi'] as String? ?? 'pending',
      ),
      noKTP: data['noKTP'] as String?,
      noSIM: data['noSIM'] as String?,
      kendaraan: data['kendaraan'] != null
          ? KendaraanModel.fromMap(data['kendaraan'] as Map<String, dynamic>)
          : null,
      saldo: (data['saldo'] as num?)?.toDouble() ?? 0,
      totalOrder: data['totalOrder'] as int? ?? 0,
      zonaOperasi: data['zonaOperasi'] as String?,
    );
  }

  Map<String, dynamic> toFirestore() => {
        'statusVerifikasi': statusVerifikasi.value,
        'noKTP': noKTP,
        'noSIM': noSIM,
        'kendaraan': kendaraan?.toMap(),
        'saldo': saldo,
        'totalOrder': totalOrder,
        'zonaOperasi': zonaOperasi,
      };

  // ── Helpers ────────────────────────────────────────────────────────────────

  bool get sudahTerverifikasi =>
      statusVerifikasi == StatusVerifikasi.terverifikasi;

  bool get profilLengkap =>
      noKTP != null && noSIM != null && kendaraan != null;

  DriverModel copyWith({
    StatusVerifikasi? statusVerifikasi,
    String? noKTP,
    String? noSIM,
    KendaraanModel? kendaraan,
    double? saldo,
    int? totalOrder,
    String? zonaOperasi,
  }) =>
      DriverModel(
        uid: uid,
        statusVerifikasi: statusVerifikasi ?? this.statusVerifikasi,
        noKTP: noKTP ?? this.noKTP,
        noSIM: noSIM ?? this.noSIM,
        kendaraan: kendaraan ?? this.kendaraan,
        saldo: saldo ?? this.saldo,
        totalOrder: totalOrder ?? this.totalOrder,
        zonaOperasi: zonaOperasi ?? this.zonaOperasi,
      );
}

// ── Enum StatusVerifikasi ──────────────────────────────────────────────────

enum StatusVerifikasi {
  pending('pending'),
  terverifikasi('terverifikasi'),
  ditolak('ditolak');

  final String value;
  const StatusVerifikasi(this.value);

  factory StatusVerifikasi.fromString(String value) {
    return StatusVerifikasi.values.firstWhere(
      (e) => e.value == value,
      orElse: () => StatusVerifikasi.pending,
    );
  }
}

// ── KendaraanModel (embedded map di dalam drivers/{uid}) ──────────────────

/// Data kendaraan driver — disimpan sebagai nested map di Firestore,
/// bukan sebagai sub-collection.
///
/// Contoh Firestore:
/// ```
/// kendaraan: {
///   jenis: "motor",         // "motor" | "mobil"
///   merk: "Honda",
///   model: "Beat",
///   tahun: 2022,
///   nopol: "B 1234 XYZ",
///   warna: "hitam"
/// }
/// ```
class KendaraanModel {
  /// Jenis kendaraan: 'motor' atau 'mobil'
  final String jenis;
  final String merk;
  final String model;
  final int tahun;

  /// Nomor polisi kendaraan
  final String nopol;

  final String? warna;

  const KendaraanModel({
    required this.jenis,
    required this.merk,
    required this.model,
    required this.tahun,
    required this.nopol,
    this.warna,
  });

  factory KendaraanModel.fromMap(Map<String, dynamic> map) => KendaraanModel(
        jenis: map['jenis'] as String,
        merk: map['merk'] as String,
        model: map['model'] as String,
        tahun: map['tahun'] as int,
        nopol: map['nopol'] as String,
        warna: map['warna'] as String?,
      );

  Map<String, dynamic> toMap() => {
        'jenis': jenis,
        'merk': merk,
        'model': model,
        'tahun': tahun,
        'nopol': nopol,
        'warna': warna,
      };

  @override
  String toString() => '$merk $model ($nopol)';
}
