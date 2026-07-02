// TODO: Implementasi LoginScreen
//
// UI yang perlu dibuat:
// - Form: email + password
// - Tombol "Masuk" → trigger authNotifierProvider.signIn()
// - Loading state saat proses login
// - Error message dari authNotifierProvider
// - TextButton "Belum punya akun? Daftar" → navigate ke RegisterScreen
//
// Navigasi setelah login ditangani otomatis oleh AppRouter (redirect by role).
// Jangan implement manual Navigator.push di sini.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implementasi form login
    return const Scaffold(
      body: Center(
        child: Text('Login Screen — TODO'),
      ),
    );
  }
}
