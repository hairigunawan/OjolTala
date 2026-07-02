// TODO: Implementasi DriverModel dengan freezed + json_serializable
//
// Jalankan code generation setelah implementasi:
//   dart run build_runner build --delete-conflicting-outputs

import 'package:cloud_firestore/cloud_firestore.dart';

/// Model data driver (extend dari UserModel atau berdiri sendiri).
///
/// Lokasi real-time disimpan di Realtime Database (node: lokasi_driver/{uid}),
/// bukan di Firestore, untuk efisiensi biaya baca.
class DriverModel {
  final String uid;
  final String nama;
  final String nomorHP;

  /// 'motor' atau 'mobil'
  final String jenisKendaraan;
  final String nomorKendaraan;
  final String? fotoUrl;

  final bool isOnline;

  /// Rating rata-rata (0.0 – 5.0), dihitung di backend / Cloud Functions
  final double rating;

  /// Total perjalanan selesai
  final int totalPerjalanan;

  const DriverModel({
    required this.uid,
    required this.nama,
    required this.nomorHP,
    required this.jenisKendaraan,
    required this.nomorKendaraan,
    this.fotoUrl,
    this.isOnline = false,
    this.rating = 0.0,
    this.totalPerjalanan = 0,
  });

  // TODO: implementasi fromFirestore, toFirestore, copyWith
  factory DriverModel.fromFirestore(DocumentSnapshot doc) {
    throw UnimplementedError('DriverModel.fromFirestore belum diimplementasi');
  }

  Map<String, dynamic> toFirestore() {
    throw UnimplementedError('DriverModel.toFirestore belum diimplementasi');
  }
}
