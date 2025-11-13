//string to idr format
extension StringExtensions on String {
  String toIdrFormat() {
    final idr = int.tryParse(this) ?? 0;
    final idrString = idr.toString().replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.');
    return 'Rp $idrString';
  }
}