/// String konstan untuk seluruh teks UI aplikasi.
/// Pisahkan dari kode agar mudah di-localize di masa mendatang.
class AppStrings {
  AppStrings._();

  // ── App ────────────────────────────────────────────────────────────────────
  static const String appName = 'Ojek Online';

  // ── Auth ───────────────────────────────────────────────────────────────────
  static const String login = 'Masuk';
  static const String register = 'Daftar';
  static const String logout = 'Keluar';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String namaLengkap = 'Nama Lengkap';
  static const String nomorHP = 'Nomor HP';
  static const String belumPunyaAkun = 'Belum punya akun? Daftar';
  static const String sudahPunyaAkun = 'Sudah punya akun? Masuk';
  static const String daftarSebagai = 'Daftar sebagai:';
  static const String roleCustomer = 'Customer';
  static const String roleDriver = 'Driver';

  // ── Order ──────────────────────────────────────────────────────────────────
  static const String pesanOjol = 'Pesan Ojol';
  static const String lokasiJemput = 'Lokasi Jemput';
  static const String tujuan = 'Tujuan';
  static const String cariDriver = 'Cari Driver';
  static const String orderDibuat = 'Order berhasil dibuat!';
  static const String lacakOrder = 'Lacak Order';
  static const String orderSelesai = 'Perjalanan Selesai';
  static const String riwayatPerjalanan = 'Riwayat Perjalanan';

  // ── Driver ─────────────────────────────────────────────────────────────────
  static const String statusOnline = 'Online – Siap Terima Order';
  static const String statusOffline = 'Offline';
  static const String terimaOrder = 'Terima';
  static const String selesaikanPerjalanan = 'Selesaikan Perjalanan';
  static const String pendapatan = 'Pendapatan';
  static const String orderAktif = 'Order Aktif';

  // ── Profil ─────────────────────────────────────────────────────────────────
  static const String profil = 'Profil';
  static const String daftarJadiDriver = 'Daftar Jadi Driver Juga';
  static const String switchModeDriver = 'Switch ke Mode Driver';

  // ── Rating ─────────────────────────────────────────────────────────────────
  static const String beriRating = 'Beri Rating';
  static const String kirimRating = 'Kirim Rating';
  static const String terimaKasihRating = 'Terima kasih atas rating-nya! 🙏';

  // ── Error ──────────────────────────────────────────────────────────────────
  static const String errorGeneral = 'Terjadi kesalahan. Coba lagi.';
  static const String errorLoginGagal = 'Login gagal. Periksa email & password.';
  static const String errorLokasiDitolak = 'Izin lokasi ditolak.';
  static const String errorLokasiNonaktif = 'GPS tidak aktif.';
}
