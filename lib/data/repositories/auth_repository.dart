// TODO: Implementasi AuthRepository
//
// Tanggung jawab:
// - Wrap FirebaseService untuk operasi autentikasi
// - Abstraksi dari detail implementasi Firebase di atas layer provider
//
// Method yang perlu diimplementasi:
// - Future<UserModel> signIn(email, password)
// - Future<UserModel> register({nama, email, password, nomorHP, role})
// - Future<UserModel?> fetchUser(uid)
// - Future<void> enableDriverMode(uid)   → set isAlsoDriver: true
// - Future<void> signOut()
// - Stream<User?> get authStateChanges
// - User? get currentUser

class AuthRepository {
  // TODO: implementasi
  AuthRepository();

  Future<void> signIn(String email, String password) {
    // TODO: implementasi
    throw UnimplementedError('AuthRepository.signIn belum diimplementasi');
  }

  Future<void> register({
    required String nama,
    required String email,
    required String password,
    required String nomorHP,
    required String role,
  }) {
    // TODO: implementasi
    throw UnimplementedError('AuthRepository.register belum diimplementasi');
  }

  Future<void> signOut() {
    // TODO: implementasi
    throw UnimplementedError('AuthRepository.signOut belum diimplementasi');
  }
}
