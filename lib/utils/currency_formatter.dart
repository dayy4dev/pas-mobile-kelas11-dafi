/// Formats numeric currency values into Indonesian Rupiah strings (e.g. `Rp 25.000`).
String formatRupiah(double value) {
  final intAmount = value.round();
  final digits = intAmount.abs().toString();
  final buffer = StringBuffer();

  for (int i = 0; i < digits.length; i++) {
    final reverseIndex = digits.length - i;
    buffer.write(digits[i]);
    if (reverseIndex > 1 && reverseIndex % 3 == 1) {
      buffer.write('.');
    }
  }

  final prefix = intAmount < 0 ? '-Rp ' : 'Rp ';
  return '$prefix$buffer';
}
