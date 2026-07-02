// TODO: Implementasi CustomerTrackingScreen
//
// UI yang perlu dibuat:
// - Google Maps dengan marker posisi driver (real-time dari RTDB)
// - Status badge dinamis: menunggu → diterima → berjalan → selesai
// - Info: alamat jemput, tujuan, tarif, nama driver
// - Stream dari detailOrderProvider(orderId)
// - Setelah status 'selesai': navigate ke RatingScreen

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomerTrackingScreen extends ConsumerWidget {
  final String orderId;
  const CustomerTrackingScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implementasi tracking screen dengan Google Maps
    return Scaffold(
      appBar: AppBar(title: const Text('Lacak Order')),
      body: Center(
        child: Text('Tracking Screen — orderId: $orderId — TODO'),
      ),
    );
  }
}
