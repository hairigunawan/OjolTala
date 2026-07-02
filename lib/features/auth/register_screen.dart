// TODO: Implementasi RegisterScreen
//
// UI yang perlu dibuat:
// - Form: nama lengkap, email, nomor HP, password
// - ChoiceChip / RadioButton untuk pilih role: 'customer' atau 'driver'
// - Tombol "Daftar Sekarang" → trigger authNotifierProvider.register()
// - Loading state dan error message
// - TextButton "Sudah punya akun? Masuk" → Navigator.pop
//
// Field role disimpan ke Firestore saat registrasi (lihat FirebasePaths.fieldRole).
// Navigasi setelah register ditangani otomatis oleh AppRouter.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RegisterScreen extends ConsumerWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implementasi form register dengan pilihan role
    return const Scaffold(
      body: Center(
        child: Text('Register Screen — TODO'),
      ),
    );
  }
}
