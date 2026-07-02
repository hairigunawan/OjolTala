// TODO: Implementasi LocationRepository
//
// Tanggung jawab:
// - Handle GPS permission (geolocator)
// - Stream posisi device
// - Update lokasi driver ke Realtime Database
// - Geocoding: koordinat ↔ alamat teks (geocoding package)
//
// Method yang perlu diimplementasi:
// - Future<LatLng> dapatkanLokasiSaatIni()
// - Stream<LatLng> pantauLokasi()
// - Future<void> updateLokasiDriver(driverId, lat, lng)   → ke RTDB
// - Stream<LatLng?> pantauLokasiDriver(driverId)          → dari RTDB
// - Future<String> koordinatKeAlamat(lat, lng)            → geocoding
// - Future<LatLng> alamatKeKoordinat(alamat)              → geocoding

class LocationRepository {
  // TODO: implementasi
  LocationRepository();

  Future<void> dapatkanLokasiSaatIni() {
    throw UnimplementedError(
        'LocationRepository.dapatkanLokasiSaatIni belum diimplementasi');
  }

  Future<void> updateLokasiDriver(String driverId, double lat, double lng) {
    throw UnimplementedError(
        'LocationRepository.updateLokasiDriver belum diimplementasi');
  }

  Future<String> koordinatKeAlamat(double lat, double lng) {
    throw UnimplementedError(
        'LocationRepository.koordinatKeAlamat belum diimplementasi');
  }
}
