import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension TimeOfDayUtils on TimeOfDay {
  /// Encodes hour and minute into milliseconds since epoch for Firestore storage.
  int timeOnly() {
    return DateTime(1970, 1, 1, hour, minute).millisecondsSinceEpoch;
  }
}

/// Formats a stored time timestamp (milliseconds since epoch) as `hh:mm a`.
String formatTaskTime(int? milliseconds) {
  if (milliseconds == null) return '';
  final time = DateTime.fromMillisecondsSinceEpoch(milliseconds);
  return DateFormat('hh:mm a').format(time);
}
