// TODO: Implementasi DriverHomeScreen
//
// UI yang perlu dibuat:
// - Toggle Online/Offline (Switch widget)
//   - Jika Online: mulai locationNotifierProvider.startTracking(driverId)
//   - Jika Offline: locationNotifierProvider.stopTracking()
// - Daftar order 'menunggu' dari orderMenungguProvider (hanya jika Online)
// - Card per order: alamatJemput, alamatTujuan, tarif + tombol "Terima"
// - Tombol "Terima" → orderNotifierProvider.terimaOrder() → navigate ke DriverActiveOrderScreen

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DriverHomeScreen extends ConsumerWidget {
  const DriverHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implementasi driver dashboard
    return const Scaffold(
      body: Center(
        child: Text('Driver Home Screen — TODO'),
      ),
    );
  }
}
