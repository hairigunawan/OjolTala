/// Konstanta path Firestore dan Realtime Database.
///
/// ATURAN:
/// - Jangan pernah hardcode string path di dalam widget/repository.
/// - Selalu gunakan konstanta dari file ini agar refactor lebih mudah.
///
/// Konvensi:
/// - Nama koleksi/field mengikuti **persis** skema Firestore yang sudah ditetapkan.
/// - Field domain bisnis → Bahasa Indonesia.
/// - Kode teknis (collection path, RTDB node) → sesuai nama di Firestore.
class FirebasePaths {
  FirebasePaths._();

  // ── Firestore: Top-level Collections ───────────────────────────────────────

  /// Koleksi user: users/{uid}
  static const String colUsers = 'users';

  /// Koleksi driver: drivers/{uid}
  /// Hanya dibuat saat role == "driver".
  static const String colDrivers = 'drivers';

  /// Koleksi order: orders/{orderId}
  static const String colOrders = 'orders';

  /// Koleksi zona tarif: zones/{zoneId}
  static const String colZones = 'zones';

  // ── Firestore: Field — users/{uid} ────────────────────────────────────────

  static const String fNama = 'nama';
  static const String fEmail = 'email';
  static const String fNoHp = 'noHp';
  static const String fAuthMethod = 'authMethod';
  static const String fRole = 'role';
  static const String fFotoProfil = 'fotoProfil';
  static const String fRating = 'rating';
  static const String fCreatedAt = 'createdAt';

  // ── Firestore: Field — drivers/{uid} ──────────────────────────────────────

  static const String fStatusVerifikasi = 'statusVerifikasi';
  static const String fNoKTP = 'noKTP';
  static const String fNoSIM = 'noSIM';
  static const String fKendaraan = 'kendaraan';
  static const String fSaldo = 'saldo';
  static const String fTotalOrder = 'totalOrder';
  static const String fZonaOperasi = 'zonaOperasi';

  // ── Firestore: Field — kendaraan (nested map) ────────────────────────────

  static const String fKendaraanJenis = 'jenis';
  static const String fKendaraanMerk = 'merk';
  static const String fKendaraanModel = 'model';
  static const String fKendaraanTahun = 'tahun';
  static const String fKendaraanNopol = 'nopol';
  static const String fKendaraanWarna = 'warna';

  // ── Firestore: Field — orders/{orderId} ───────────────────────────────────

  static const String fIdCustomer = 'idCustomer';
  static const String fIdDriver = 'idDriver';
  static const String fLokasiJemput = 'lokasiJemput';
  static const String fLokasiTujuan = 'lokasiTujuan';
  static const String fAlamatJemput = 'alamatJemput';
  static const String fAlamatTujuan = 'alamatTujuan';
  static const String fStatus = 'status';
  static const String fTarif = 'tarif';
  static const String fRatingCustomer = 'ratingCustomer';
  static const String fRatingDriver = 'ratingDriver';
  static const String fWaktuDibuat = 'waktuDibuat';
  static const String fWaktuDiterima = 'waktuDiterima';
  static const String fWaktuJemput = 'waktuJemput';
  static const String fWaktuSelesai = 'waktuSelesai';

  // ── Firestore: Field — zones/{zoneId} ─────────────────────────────────────

  static const String fNamaZona = 'namaZona';
  static const String fTarifPerKm = 'tarifPerKm';
  static const String fTarifMinimum = 'tarifMinimum';
  static const String fBatasZona = 'batasZona';

  // ── Realtime Database: Nodes ──────────────────────────────────────────────

  /// /lokasiDriver/{driverUid} → {lat, lng, updatedAt}
  /// Diupdate tiap 10m saat driver online. Digunakan untuk tracking real-time.
  static const String nodeLokasiDriver = 'lokasiDriver';

  /// /orderAktif/{orderId} → mirror status order untuk latency rendah
  static const String nodeOrderAktif = 'orderAktif';

  // ── AuthMethod values ──────────────────────────────────────────────────────

  static const String authEmail = 'email';
  static const String authPhone = 'phone';

  // ── Role values ────────────────────────────────────────────────────────────

  static const String roleCustomer = 'customer';
  static const String roleDriver = 'driver';

  // ── StatusVerifikasi values ────────────────────────────────────────────────

  static const String verifikasiPending = 'pending';
  static const String verifikasiTerverifikasi = 'terverifikasi';
  static const String verifikasiDitolak = 'ditolak';

  // ── Order Status values ────────────────────────────────────────────────────

  static const String statusMenunggu = 'menunggu';
  static const String statusDiterima = 'diterima';
  static const String statusDijemput = 'dijemput';  // driver menuju jemput
  static const String statusBerjalan = 'berjalan';  // dalam perjalanan
  static const String statusSelesai = 'selesai';
  static const String statusDibatalkan = 'dibatalkan';

  // ── Helpers ────────────────────────────────────────────────────────────────

  /// Path dokumen user: users/{uid}
  static String userDoc(String uid) => '$colUsers/$uid';

  /// Path dokumen driver: drivers/{uid}
  static String driverDoc(String uid) => '$colDrivers/$uid';

  /// Path dokumen order: orders/{orderId}
  static String orderDoc(String orderId) => '$colOrders/$orderId';

  /// Path node lokasi driver di RTDB: lokasiDriver/{uid}
  static String lokasiDriverNode(String uid) => '$nodeLokasiDriver/$uid';
}
