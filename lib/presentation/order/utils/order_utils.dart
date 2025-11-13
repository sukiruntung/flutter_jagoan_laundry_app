class OrderUtils {
  static String formatDateTime(DateTime dt) {
    // Format: dd/MM/yyyy HH:mm
    final day = dt.day.toString().padLeft(2, '0');
    final month = dt.month.toString().padLeft(2, '0');
    final year = dt.year.toString();
    final hour = dt.hour.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$day/$month/$year $hour:$minute';
  }

  static String formatCurrency(num n) {
    // Format: Rp. 25,000
    final str = n.toString();
    final parts = <String>[];

    // Split into groups of 3 from right to left
    for (int i = str.length; i > 0; i -= 3) {
      final start = i - 3 < 0 ? 0 : i - 3;
      parts.insert(0, str.substring(start, i));
    }

    return 'Rp. ${parts.join(',')}';
  }
}
