// TODO: Implementasi location providers (Riverpod)
//
// Providers yang perlu dibuat:
//
// 1. locationRepositoryProvider → Provider<LocationRepository>
//
// 2. lokasiSaatIniProvider → FutureProvider<LatLng>
//    One-shot: ambil posisi GPS saat ini dengan permission handling.
//
// 3. streamLokasiDriverProvider → StreamProvider.family<LatLng?, String>
//    Stream lokasi driver dari RTDB (untuk customer tracking driver).
//
// 4. locationNotifierProvider → StateNotifierProvider<LocationNotifier, AsyncValue<void>>
//    Notifier untuk:
//    - startTracking(driverId): mulai stream GPS dan upload ke RTDB
//    - stopTracking(): hentikan stream dan cleanup

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/location_repository.dart';

// TODO: implementasi semua provider di atas
final locationRepositoryProvider = Provider<LocationRepository>(
  (_) => LocationRepository(),
);

// TODO: lokasiSaatIniProvider
// TODO: streamLokasiDriverProvider
// TODO: LocationNotifier class
// TODO: locationNotifierProvider
