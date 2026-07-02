// TODO: Implementasi order providers (Riverpod)
//
// Providers yang perlu dibuat:
//
// 1. orderRepositoryProvider → Provider<OrderRepository>
//
// 2. orderMenungguProvider → StreamProvider<List<OrderModel>>
//    Stream semua order berstatus 'menunggu' (untuk driver).
//
// 3. orderCustomerProvider → StreamProvider.family<List<OrderModel>, String>
//    Stream order milik customer berdasarkan idCustomer.
//
// 4. detailOrderProvider → StreamProvider.family<OrderModel?, String>
//    Stream satu order untuk tracking real-time.
//
// 5. orderNotifierProvider → StateNotifierProvider<OrderNotifier, AsyncValue<void>>
//    Notifier untuk aksi: buatOrder, terimaOrder, selesaikanOrder, nilaiOrder.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/order_repository.dart';

// TODO: implementasi semua provider di atas
final orderRepositoryProvider = Provider<OrderRepository>(
  (_) => OrderRepository(),
);

// TODO: orderMenungguProvider
// TODO: orderCustomerProvider
// TODO: detailOrderProvider
// TODO: OrderNotifier class
// TODO: orderNotifierProvider
