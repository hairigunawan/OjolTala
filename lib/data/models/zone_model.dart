// TODO: Implementasi ZoneModel dengan freezed + json_serializable
//
// Jalankan code generation setelah implementasi:
//   dart run build_runner build --delete-conflicting-outputs

import 'package:cloud_firestore/cloud_firestore.dart';

/// Model data zona tarif.
///
/// Zona digunakan untuk menentukan tarif perjalanan berdasarkan wilayah.
/// Setiap zona memiliki [tarifPerKm] dan [tarifMinimum] dalam Rupiah.
///
/// Tersimpan di koleksi: FirebasePaths.zonesCollection
class ZoneModel {
  final String id;

  /// Nama zona, mis. 'Zona A – Pusat Kota', 'Zona B – Pinggiran'
  final String namaZona;

  /// Tarif per kilometer dalam Rupiah
  final double tarifPerKm;

  /// Tarif minimum dalam Rupiah (untuk jarak pendek)
  final double tarifMinimum;

  /// Batas wilayah zona (list GeoPoint polygon) — opsional untuk MVP
  final List<GeoPoint>? batasZona;

  const ZoneModel({
    required this.id,
    required this.namaZona,
    required this.tarifPerKm,
    required this.tarifMinimum,
    this.batasZona,
  });

  // TODO: implementasi fromFirestore, toFirestore, copyWith
  factory ZoneModel.fromFirestore(DocumentSnapshot doc) {
    throw UnimplementedError('ZoneModel.fromFirestore belum diimplementasi');
  }

  Map<String, dynamic> toFirestore() {
    throw UnimplementedError('ZoneModel.toFirestore belum diimplementasi');
  }
}
