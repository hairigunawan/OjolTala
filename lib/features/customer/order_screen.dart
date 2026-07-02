// TODO: Implementasi CustomerOrderScreen
//
// UI yang perlu dibuat:
// - Input "Lokasi Jemput" (text + map picker)
// - Input "Tujuan" (text + map picker)
// - Estimasi tarif (berdasarkan ZoneModel / tarifPerKm)
// - Tombol "Cari Driver" → orderNotifierProvider.buatOrder(...)
// - Loading state saat mencari driver
//
// Setelah order dibuat, navigate ke CustomerTrackingScreen dengan orderId.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomerOrderScreen extends ConsumerWidget {
  const CustomerOrderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implementasi order screen
    return const Scaffold(
      body: Center(
        child: Text('Customer Order Screen — TODO'),
      ),
    );
  }
}
