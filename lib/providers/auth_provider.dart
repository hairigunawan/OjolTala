// TODO: Implementasi auth providers (Riverpod)
//
// Providers yang perlu dibuat:
//
// 1. authRepositoryProvider → Provider<AuthRepository>
//    Inject AuthRepository ke seluruh app.
//
// 2. authStateProvider → StreamProvider<User?>
//    Stream Firebase auth state changes.
//    Gunakan untuk mendeteksi login/logout.
//
// 3. currentUserProvider → FutureProvider<UserModel?>
//    Fetch UserModel dari Firestore berdasarkan auth state.
//    Null jika belum login.
//
// 4. userRoleProvider → Provider<String?>
//    Derive role dari currentUserProvider.
//    Digunakan oleh AppRouter untuk redirect.
//
// 5. authNotifierProvider → StateNotifierProvider<AuthNotifier, AsyncValue<UserModel?>>
//    Notifier untuk aksi: signIn, register, enableDriverMode, signOut.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/auth_repository.dart';

// TODO: implementasi semua provider di atas
final authRepositoryProvider = Provider<AuthRepository>(
  (_) => AuthRepository(),
);

// TODO: authStateProvider
// TODO: currentUserProvider
// TODO: userRoleProvider
// TODO: AuthNotifier class
// TODO: authNotifierProvider
