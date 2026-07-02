/// Konstanta path Firestore dan Realtime Database.
///
/// ATURAN:
/// - Jangan pernah hardcode string path di dalam widget/repository.
/// - Selalu gunakan konstanta dari file ini agar refactor lebih mudah.
///
/// Konvensi penamaan path:
/// - Koleksi Firestore  → [PascalCase]Collection
/// - Sub-koleksi        → [parent][PascalCase]Collection
/// - Field dokumen      → camelCase (Bahasa Indonesia untuk domain bisnis)
/// - Node RTDB          → [camelCase]Node
class FirebasePaths {
  FirebasePaths._();

  // ── Firestore Collections ──────────────────────────────────────────────────

  /// /users/{uid}
  static const String usersCollection = 'users';

  /// /orders/{orderId}
  static const String ordersCollection = 'orders';

  /// /zones/{zoneId}
  static const String zonesCollection = 'zones';

  /// /drivers/{uid}
  static const String driversCollection = 'drivers';

  // ── Firestore Sub-collections ──────────────────────────────────────────────

  /// /users/{uid}/riwayat_order/{orderId}
  static const String riwayatOrderSubCollection = 'riwayat_order';

  // ── Firestore Field Names (domain bisnis → Bahasa Indonesia) ──────────────

  // User / Driver fields
  static const String fieldNama = 'nama';
  static const String fieldEmail = 'email';
  static const String fieldNomorHP = 'nomorHP';
  static const String fieldRole = 'role';
  static const String fieldIsAlsoDriver = 'isAlsoDriver';
  static const String fieldIsOnline = 'isOnline';
  static const String fieldLokasiSaatIni = 'lokasiSaatIni';
  static const String fieldRating = 'rating';
  static const String fieldTotalPerjalanan = 'totalPerjalanan';
  static const String fieldFotoUrl = 'fotoUrl';
  static const String fieldNomorKendaraan = 'nomorKendaraan';
  static const String fieldJenisKendaraan = 'jenisKendaraan';
  static const String fieldTanggalDaftar = 'tanggalDaftar';

  // Order fields
  static const String fieldIdCustomer = 'idCustomer';
  static const String fieldIdDriver = 'idDriver';
  static const String fieldLokasiJemput = 'lokasiJemput';
  static const String fieldLokasiTujuan = 'lokasiTujuan';
  static const String fieldAlamatJemput = 'alamatJemput';
  static const String fieldAlamatTujuan = 'alamatTujuan';
  static const String fieldStatus = 'status';
  static const String fieldTarif = 'tarif';
  static const String fieldRatingCustomer = 'ratingCustomer';
  static const String fieldRatingDriver = 'ratingDriver';
  static const String fieldWaktuDibuat = 'waktuDibuat';
  static const String fieldWaktuDiterima = 'waktuDiterima';
  static const String fieldWaktuSelesai = 'waktuSelesai';

  // Zone fields
  static const String fieldNamaZona = 'namaZona';
  static const String fieldTarifPerKm = 'tarifPerKm';
  static const String fieldTarifMinimum = 'tarifMinimum';
  static const String fieldBatasZona = 'batasZona';

  // ── Realtime Database Nodes ────────────────────────────────────────────────

  /// /lokasi_driver/{driverId}
  static const String lokasiDriverNode = 'lokasi_driver';

  /// /order_aktif/{orderId}
  static const String orderAktifNode = 'order_aktif';

  // ── Role Values ────────────────────────────────────────────────────────────
  static const String roleCustomer = 'customer';
  static const String roleDriver = 'driver';

  // ── Order Status Values ────────────────────────────────────────────────────
  static const String statusMenunggu = 'menunggu';
  static const String statusDiterima = 'diterima';
  static const String statusBerjalan = 'berjalan';
  static const String statusSelesai = 'selesai';
  static const String statusDibatalkan = 'dibatalkan';
}
