import 'package:intl/src/intl/number_format.dart';
class Utility{
  Utility._();
  static String formatIndianCurrency(String amount) {
    double d = double.tryParse(amount) ?? 0.0;
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: d % 1 == 0 ? 0 : 2,
    );

    return formatter.format(double.tryParse(amount) ?? 0.0);
  }

}

