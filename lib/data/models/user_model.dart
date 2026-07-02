import 'package:cloud_firestore/cloud_firestore.dart';

/// Model untuk koleksi: users/{uid}
///
/// Skema Firestore:
/// ```
/// users/{uid}
/// ├── nama: string
/// ├── email: string | null       ← null jika daftar via phone
/// ├── noHp: string | null        ← null jika daftar via email
/// ├── authMethod: "email"|"phone"
/// ├── role: "customer"|"driver"
/// ├── fotoProfil: string | null
/// ├── rating: number
/// └── createdAt: timestamp
/// ```
///
/// Catatan role switching:
/// Untuk fitur "1 akun bisa jadi customer & driver", tambahkan field
/// `isAlsoDriver: bool` di Firestore dan update enum di sini.
/// Saat ini schema hanya mendukung 1 role per akun.
class UserModel {
  final String uid;
  final String nama;

  /// Null jika user daftar via nomor HP
  final String? email;

  /// Null jika user daftar via email
  final String? noHp;

  /// Metode autentikasi yang dipakai saat registrasi.
  /// Nilai: [AuthMethod.email] atau [AuthMethod.phone]
  final AuthMethod authMethod;

  /// Role aktif user. Nilai: [UserRole.customer] atau [UserRole.driver]
  final UserRole role;

  /// URL foto profil (dari Firebase Storage). Null jika belum upload.
  final String? fotoProfil;

  /// Rating rata-rata (0.0 – 5.0). Default: 0.
  final double rating;

  final DateTime createdAt;

  const UserModel({
    required this.uid,
    required this.nama,
    this.email,
    this.noHp,
    required this.authMethod,
    required this.role,
    this.fotoProfil,
    this.rating = 0,
    required this.createdAt,
  }) : assert(
          email != null || noHp != null,
          'UserModel harus memiliki email atau noHp',
        );

  // ── Factory ────────────────────────────────────────────────────────────────

  factory UserModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return UserModel(
      uid: doc.id,
      nama: data['nama'] as String,
      email: data['email'] as String?,
      noHp: data['noHp'] as String?,
      authMethod: AuthMethod.fromString(data['authMethod'] as String),
      role: UserRole.fromString(data['role'] as String),
      fotoProfil: data['fotoProfil'] as String?,
      rating: (data['rating'] as num?)?.toDouble() ?? 0,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  // ── Serialization ──────────────────────────────────────────────────────────

  Map<String, dynamic> toFirestore() => {
        'nama': nama,
        'email': email,
        'noHp': noHp,
        'authMethod': authMethod.value,
        'role': role.value,
        'fotoProfil': fotoProfil,
        'rating': rating,
        'createdAt': Timestamp.fromDate(createdAt),
      };

  // ── Helpers ────────────────────────────────────────────────────────────────

  bool get isDriver => role == UserRole.driver;
  bool get isCustomer => role == UserRole.customer;

  /// Inisial nama untuk avatar (mis. "Budi Santoso" → "BS")
  String get inisial {
    final parts = nama.trim().split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + parts.last[0]).toUpperCase();
  }

  UserModel copyWith({
    String? nama,
    String? email,
    String? noHp,
    AuthMethod? authMethod,
    UserRole? role,
    String? fotoProfil,
    double? rating,
  }) =>
      UserModel(
        uid: uid,
        nama: nama ?? this.nama,
        email: email ?? this.email,
        noHp: noHp ?? this.noHp,
        authMethod: authMethod ?? this.authMethod,
        role: role ?? this.role,
        fotoProfil: fotoProfil ?? this.fotoProfil,
        rating: rating ?? this.rating,
        createdAt: createdAt,
      );

  @override
  String toString() =>
      'UserModel(uid: $uid, nama: $nama, role: ${role.value})';
}

// ── Enums ──────────────────────────────────────────────────────────────────

enum AuthMethod {
  email('email'),
  phone('phone');

  final String value;
  const AuthMethod(this.value);

  factory AuthMethod.fromString(String value) {
    return AuthMethod.values.firstWhere(
      (e) => e.value == value,
      orElse: () => throw ArgumentError('AuthMethod tidak valid: $value'),
    );
  }
}

enum UserRole {
  customer('customer'),
  driver('driver');

  final String value;
  const UserRole(this.value);

  factory UserRole.fromString(String value) {
    return UserRole.values.firstWhere(
      (e) => e.value == value,
      orElse: () => throw ArgumentError('UserRole tidak valid: $value'),
    );
  }
}
