// TODO: Implementasi RatingScreen
//
// UI yang perlu dibuat:
// - Judul "Bagaimana perjalananmu?"
// - Bintang interaktif 1–5
// - Tombol "Kirim Rating"
// - Konfirmasi sukses setelah submit
//
// Logic:
// - Jika currentUser.role == 'customer': submit ke ratingCustomer field
// - Jika currentUser.role == 'driver': submit ke ratingDriver field
// - Gunakan orderNotifierProvider.nilaiOrder(...)
//
// Setelah submit: navigate back ke home screen (customer atau driver)

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RatingScreen extends ConsumerWidget {
  final String orderId;
  const RatingScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implementasi rating screen
    return Scaffold(
      appBar: AppBar(title: const Text('Beri Rating')),
      body: Center(
        child: Text('Rating Screen — orderId: $orderId — TODO'),
      ),
    );
  }
}
