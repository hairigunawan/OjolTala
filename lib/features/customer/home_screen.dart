// TODO: Implementasi CustomerHomeScreen
//
// UI yang perlu dibuat:
// - Salam personalised: "Halo, {nama}!"
// - Tombol "Pesan Ojol" → navigate ke CustomerOrderScreen
// - Tombol "Riwayat Perjalanan"
// - Jika user.isAlsoDriver == true: tampilkan tombol "Switch ke Mode Driver"
// - AppBar dengan icon profil dan logout

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomerHomeScreen extends ConsumerWidget {
  const CustomerHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implementasi home screen customer
    return const Scaffold(
      body: Center(
        child: Text('Customer Home Screen — TODO'),
      ),
    );
  }
}
