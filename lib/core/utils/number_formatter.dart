import 'package:intl/intl.dart';

class NumberFormatter {
  static String formatPrice(double? value) {
    if (value == null) return 'N/A';
    if (value >= 1) return '\$${NumberFormat('#,##0.00').format(value)}';
    return '\$${NumberFormat('#,##0.00000000').format(value)}';
  }

  static String formatLargeNumber(double? value) {
    if (value == null) return 'N/A';
    if (value >= 1e12) return '\$${(value / 1e12).toStringAsFixed(2)}T';
    if (value >= 1e9) return '\$${(value / 1e9).toStringAsFixed(2)}B';
    if (value >= 1e6) return '\$${(value / 1e6).toStringAsFixed(2)}M';
    return '\$${NumberFormat('#,##0').format(value)}';
  }

  static String formatPercent(double? value) {
    if (value == null) return 'N/A';
    return '${value >= 0 ? '+' : ''}${value.toStringAsFixed(2)}%';
  }

  static String formatSupply(double? value, String symbol) {
    if (value == null) return '∞ uncapped';
    if (value >= 1e6) return '${(value / 1e6).toStringAsFixed(2)}M ${symbol.toUpperCase()}';
    return '${NumberFormat('#,##0').format(value)} ${symbol.toUpperCase()}';
  }
}
