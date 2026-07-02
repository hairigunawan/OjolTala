import 'package:intl/intl.dart';

class AppUtils {
  AppUtils._();

  /// Format harga ke rupiah: 15000 → "Rp 15.000"
  static String formatRupiah(num amount) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  /// Format timestamp ke "HH:mm, dd MMM yyyy"
  static String formatDateTime(DateTime dt) {
    return DateFormat('HH:mm, dd MMM yyyy', 'id_ID').format(dt);
  }

  /// Inisial nama untuk avatar (mis. "Budi Santoso" → "BS")
  static String getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + parts.last[0]).toUpperCase();
  }
}
