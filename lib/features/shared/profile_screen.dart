// TODO: Implementasi ProfileScreen
//
// UI yang perlu dibuat:
// - Avatar (CircleAvatar dengan inisial nama jika foto belum ada)
// - Nama, role badge, email, nomor HP
// - Tombol edit profil
// - Jika role == 'customer' dan isAlsoDriver == false:
//     Tampilkan tombol "Daftar Jadi Driver Juga"
//     → authNotifierProvider.enableDriverMode(uid) (set isAlsoDriver: true)
// - Tombol logout

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implementasi profile screen
    return const Scaffold(
      appBar: AppBar(title: Text('Profil')),
      body: Center(
        child: Text('Profile Screen — TODO'),
      ),
    );
  }
}
