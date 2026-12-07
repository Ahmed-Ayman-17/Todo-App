import 'package:intl/intl.dart';

extension DateTimeUtils on DateTime {
  /// Returns midnight (00:00:00.000) of this date in milliseconds since epoch.
  int dateOnly() {
    return DateTime(year, month, day).millisecondsSinceEpoch;
  }
}

/// Formats a stored date timestamp (milliseconds since epoch) as `dd/MM/yyyy`.
String formatTaskDate(int? milliseconds) {
  if (milliseconds == null) return '';
  final date = DateTime.fromMillisecondsSinceEpoch(milliseconds);
  return DateFormat('dd/MM/yyyy').format(date);
}
