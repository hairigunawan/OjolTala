// TODO: Implementasi AppRouter menggunakan go_router
//
// Pola: GoRouter dengan redirect berdasarkan auth state dan role user.
//
// Logika redirect:
// 1. User belum login → /login
// 2. User login, role == 'customer' → /customer/home
// 3. User login, role == 'driver'   → /driver/home
// 4. User di halaman auth tapi sudah login → redirect ke home sesuai role
//
// Route list:
// /login                  → LoginScreen
// /register               → RegisterScreen
// /customer/home          → CustomerHomeScreen
// /customer/order         → CustomerOrderScreen
// /customer/tracking/:id  → CustomerTrackingScreen(orderId)
// /driver/home            → DriverHomeScreen
// /driver/active/:id      → DriverActiveOrderScreen(orderId)
// /driver/earnings        → DriverEarningsScreen
// /profile                → ProfileScreen
// /rating/:id             → RatingScreen(orderId)
//
// Gunakan GoRouter.refreshListenable untuk re-evaluate redirect
// saat authStateProvider atau currentUserProvider berubah.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// TODO: implementasi appRouterProvider dengan redirect logic lengkap
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/login',
    routes: [
      // TODO: tambahkan semua routes di bawah ini
      GoRoute(
        path: '/login',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Login — TODO')),
        ),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Register — TODO')),
        ),
      ),
      GoRoute(
        path: '/customer/home',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Customer Home — TODO')),
        ),
      ),
      GoRoute(
        path: '/driver/home',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Driver Home — TODO')),
        ),
      ),
    ],
  );
});
