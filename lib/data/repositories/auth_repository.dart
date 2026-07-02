// TODO: Implementasi AuthRepository
//
// Tanggung jawab:
// - Wrap FirebaseService untuk operasi autentikasi
// - Buat dokumen users/{uid} DAN drivers/{uid} saat registrasi driver
// - Abstraksi dari detail implementasi Firebase di layer provider
//
// Method yang perlu diimplementasi (lihat TODO di masing-masing method):

import '../models/user_model.dart';
import '../models/driver_model.dart';

class AuthRepository {
  AuthRepository();

  // ── Auth State ─────────────────────────────────────────────────────────────

  // TODO: Stream<User?> get authStateChanges
  //   → FirebaseService.instance.auth.authStateChanges()

  // TODO: User? get currentUser
  //   → FirebaseService.instance.auth.currentUser

  // ── Login ──────────────────────────────────────────────────────────────────

  /// Login dengan email & password.
  /// Kembalikan [UserModel] yang diambil dari Firestore.
  Future<UserModel> signInWithEmail(String email, String password) {
    // TODO: implementasi
    // 1. auth.signInWithEmailAndPassword(email, password)
    // 2. fetchUser(credential.user!.uid)
    throw UnimplementedError();
  }

  /// Login / registrasi dengan nomor HP (Firebase Phone Auth).
  /// Flow: kirim OTP → verifikasi OTP → cek apakah user sudah ada.
  Future<void> verifyPhoneNumber({
    required String noHp,
    required Function(String verificationId) onCodeSent,
    required Function(Object error) onError,
  }) {
    // TODO: implementasi Firebase Phone Auth
    // auth.verifyPhoneNumber(...)
    throw UnimplementedError();
  }

  Future<UserModel> signInWithOtp({
    required String verificationId,
    required String otp,
    required String nama,          // diperlukan jika user baru
    required UserRole role,        // diperlukan jika user baru
  }) {
    // TODO: implementasi
    // 1. PhoneAuthProvider.credential(verificationId, otp)
    // 2. auth.signInWithCredential(credential)
    // 3. Jika user baru (additionalUserInfo.isNewUser): buat dokumen Firestore
    // 4. Jika user lama: fetchUser(uid)
    throw UnimplementedError();
  }

  // ── Registrasi ─────────────────────────────────────────────────────────────

  /// Registrasi dengan email & password.
  ///
  /// Jika [role] == driver: buat 2 dokumen:
  /// - users/{uid}   → data profil user
  /// - drivers/{uid} → data driver dengan nilai default (DriverModel.initial)
  Future<UserModel> registerWithEmail({
    required String nama,
    required String email,
    required String password,
    required UserRole role,
  }) {
    // TODO: implementasi
    // 1. auth.createUserWithEmailAndPassword(email, password)
    // 2. Buat UserModel dengan authMethod: AuthMethod.email
    // 3. Simpan ke users/{uid}
    // 4. Jika role == driver: simpan DriverModel.initial(uid) ke drivers/{uid}
    //    → gunakan batch write agar atomic
    throw UnimplementedError();
  }

  // ── Fetch ──────────────────────────────────────────────────────────────────

  /// Ambil data user dari Firestore berdasarkan UID.
  Future<UserModel?> fetchUser(String uid) {
    // TODO: firestore.collection('users').doc(uid).get()
    throw UnimplementedError();
  }

  /// Ambil data driver dari Firestore berdasarkan UID.
  Future<DriverModel?> fetchDriver(String uid) {
    // TODO: firestore.collection('drivers').doc(uid).get()
    throw UnimplementedError();
  }

  // ── Update ─────────────────────────────────────────────────────────────────

  /// Update foto profil user.
  Future<void> updateFotoProfil(String uid, String fotoUrl) {
    // TODO: firestore.collection('users').doc(uid).update({'fotoProfil': fotoUrl})
    throw UnimplementedError();
  }

  // ── Sign Out ───────────────────────────────────────────────────────────────

  Future<void> signOut() {
    // TODO: FirebaseService.instance.auth.signOut()
    throw UnimplementedError();
  }
}
