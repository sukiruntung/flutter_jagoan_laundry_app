//int to idr format
extension IntExtensions on int {
  String toIdrFormat() {
    final idr = this;
    final idrString = idr.toString().replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.');
    return 'Rp $idrString';
  }
}