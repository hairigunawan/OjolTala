// TODO: Implementasi OrderRepository
//
// Tanggung jawab:
// - CRUD order di Firestore
// - Stream order real-time untuk customer dan driver
//
// Method yang perlu diimplementasi:
// - Future<String> buatOrder({idCustomer, lokasiJemput, lokasiTujuan, alamatJemput, alamatTujuan, tarif})
// - Stream<List<OrderModel>> pantauOrderCustomer(customerId)
// - Stream<List<OrderModel>> pantauOrderMenunggu()    → untuk driver
// - Stream<OrderModel?> pantauOrder(orderId)          → real-time tracking
// - Future<void> terimaOrder(orderId, driverId)
// - Future<void> selesaikanOrder(orderId)
// - Future<void> batalkanOrder(orderId)
// - Future<void> nilaiOrder({orderId, ratingCustomer?, ratingDriver?})

class OrderRepository {
  // TODO: implementasi
  OrderRepository();

  Future<String> buatOrder({
    required String idCustomer,
    // TODO: tambah parameter lokasi, alamat, tarif
  }) {
    throw UnimplementedError('OrderRepository.buatOrder belum diimplementasi');
  }

  Future<void> terimaOrder(String orderId, String driverId) {
    throw UnimplementedError('OrderRepository.terimaOrder belum diimplementasi');
  }

  Future<void> selesaikanOrder(String orderId) {
    throw UnimplementedError(
        'OrderRepository.selesaikanOrder belum diimplementasi');
  }

  Future<void> batalkanOrder(String orderId) {
    throw UnimplementedError(
        'OrderRepository.batalkanOrder belum diimplementasi');
  }
}
