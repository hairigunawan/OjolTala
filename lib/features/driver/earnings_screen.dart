// TODO: Implementasi DriverEarningsScreen
//
// UI yang perlu dibuat:
// - Total pendapatan hari ini / minggu ini / bulan ini
// - Daftar riwayat perjalanan selesai beserta tarif
// - Rating rata-rata driver
// - Total perjalanan
//
// Data source: query Firestore orderan dengan idDriver == uid dan status == 'selesai'
// Pertimbangkan Cloud Functions untuk aggregasi pendapatan agar hemat Firestore reads.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DriverEarningsScreen extends ConsumerWidget {
  const DriverEarningsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implementasi earnings screen
    return const Scaffold(
      appBar: AppBar(title: Text('Pendapatan')),
      body: Center(
        child: Text('Driver Earnings Screen — TODO'),
      ),
    );
  }
}
