// TODO: Implementasi DriverActiveOrderScreen
//
// UI yang perlu dibuat:
// - Info order: alamat jemput, tujuan, tarif
// - Google Maps dengan rute dari posisi driver ke jemput/tujuan
// - Tombol "Selesaikan Perjalanan" → orderNotifierProvider.selesaikanOrder()
// - Setelah selesai: navigate ke RatingScreen
//
// Stream: detailOrderProvider(orderId) untuk update status real-time

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DriverActiveOrderScreen extends ConsumerWidget {
  final String orderId;
  const DriverActiveOrderScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implementasi active order screen
    return Scaffold(
      appBar: AppBar(title: const Text('Order Aktif')),
      body: Center(
        child: Text('Driver Active Order — orderId: $orderId — TODO'),
      ),
    );
  }
}
