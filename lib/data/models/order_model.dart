// TODO: Implementasi OrderModel dengan freezed + json_serializable
//
// Jalankan code generation setelah implementasi:
//   dart run build_runner build --delete-conflicting-outputs

import 'package:cloud_firestore/cloud_firestore.dart';

/// Model data order perjalanan.
///
/// Status order mengikuti enum di FirebasePaths:
/// menunggu → diterima → berjalan → selesai | dibatalkan
///
/// Nama field menggunakan Bahasa Indonesia sesuai skema Firestore.
class OrderModel {
  final String id;
  final String idCustomer;
  final String? idDriver;

  // Lokasi disimpan sebagai GeoPoint di Firestore
  final GeoPoint lokasiJemput;
  final GeoPoint lokasiTujuan;
  final String alamatJemput;
  final String alamatTujuan;

  /// Nilai: FirebasePaths.statusMenunggu/Diterima/Berjalan/Selesai/Dibatalkan
  final String status;

  /// Tarif dalam Rupiah
  final double tarif;

  final double? ratingCustomer;  // rating dari customer ke driver
  final double? ratingDriver;    // rating dari driver ke customer

  final DateTime waktuDibuat;
  final DateTime? waktuDiterima;
  final DateTime? waktuJemput;
  final DateTime? waktuSelesai;

  const OrderModel({
    required this.id,
    required this.idCustomer,
    this.idDriver,
    required this.lokasiJemput,
    required this.lokasiTujuan,
    required this.alamatJemput,
    required this.alamatTujuan,
    required this.status,
    required this.tarif,
    this.ratingCustomer,
    this.ratingDriver,
    required this.waktuDibuat,
    this.waktuDiterima,
    this.waktuJemput,
    this.waktuSelesai,
  });

  // TODO: implementasi fromFirestore, toFirestore, copyWith
  factory OrderModel.fromFirestore(DocumentSnapshot doc) {
    throw UnimplementedError('OrderModel.fromFirestore belum diimplementasi');
  }

  Map<String, dynamic> toFirestore() {
    throw UnimplementedError('OrderModel.toFirestore belum diimplementasi');
  }
}
