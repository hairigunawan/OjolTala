// TODO: Implementasi Validators
//
// File ini berisi semua fungsi validasi form untuk aplikasi.
// Pisahkan dari UI agar testable dan reusable.
//
// Yang perlu diimplementasikan:
// - validateEmail(String? value) → String?
// - validatePassword(String? value) → String?
// - validateNamaLengkap(String? value) → String?
// - validateNomorHP(String? value) → String?

class Validators {
  Validators._();

  /// Validasi format email.
  static String? validateEmail(String? value) {
    // TODO: implementasi
    if (value == null || value.isEmpty) return 'Email wajib diisi';
    if (!value.contains('@') || !value.contains('.')) {
      return 'Format email tidak valid';
    }
    return null;
  }

  /// Validasi password (minimum 6 karakter).
  static String? validatePassword(String? value) {
    // TODO: implementasi — tambahkan aturan kompleksitas jika perlu
    if (value == null || value.isEmpty) return 'Password wajib diisi';
    if (value.length < 6) return 'Password minimal 6 karakter';
    return null;
  }

  /// Validasi nama lengkap.
  static String? validateNamaLengkap(String? value) {
    // TODO: implementasi
    if (value == null || value.trim().isEmpty) {
      return 'Nama lengkap wajib diisi';
    }
    if (value.trim().length < 2) return 'Nama terlalu pendek';
    return null;
  }

  /// Validasi nomor HP Indonesia (awalan 08xx atau +628xx).
  static String? validateNomorHP(String? value) {
    // TODO: implementasi regex lebih ketat
    if (value == null || value.isEmpty) return 'Nomor HP wajib diisi';
    if (value.length < 9) return 'Nomor HP tidak valid';
    return null;
  }
}
