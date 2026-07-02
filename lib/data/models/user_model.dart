// TODO: Implementasi UserModel dengan freezed + json_serializable
//
// Jalankan code generation setelah implementasi:
//   dart run build_runner build --delete-conflicting-outputs
//
// Field domain bisnis menggunakan Bahasa Indonesia sesuai skema Firestore.

import 'package:cloud_firestore/cloud_firestore.dart';

/// Model data pengguna (customer atau driver).
///
/// Field [role] menentukan alur aplikasi:
/// - 'customer' → masuk ke flow customer
/// - 'driver'   → masuk ke flow driver
///
/// Field [isAlsoDriver] memungkinkan 1 akun customer bisa switch ke mode driver
/// tanpa membuat akun baru.
class UserModel {
  final String uid;
  final String nama;
  final String email;
  final String nomorHP;

  /// Nilai: FirebasePaths.roleCustomer atau FirebasePaths.roleDriver
  final String role;

  /// Jika true, akun ini juga bisa beroperasi sebagai driver.
  final bool isAlsoDriver;

  final String? fotoUrl;
  final DateTime tanggalDaftar;

  const UserModel({
    required this.uid,
    required this.nama,
    required this.email,
    required this.nomorHP,
    required this.role,
    this.isAlsoDriver = false,
    this.fotoUrl,
    required this.tanggalDaftar,
  });

  // TODO: ganti dengan freezed factory setelah code gen setup
  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    // TODO: implementasi
    throw UnimplementedError('UserModel.fromFirestore belum diimplementasi');
  }

  Map<String, dynamic> toFirestore() {
    // TODO: implementasi
    throw UnimplementedError('UserModel.toFirestore belum diimplementasi');
  }

  UserModel copyWith({
    // TODO: implementasi
    String? nama,
    String? nomorHP,
    String? role,
    bool? isAlsoDriver,
    String? fotoUrl,
  }) {
    throw UnimplementedError('UserModel.copyWith belum diimplementasi');
  }
}
