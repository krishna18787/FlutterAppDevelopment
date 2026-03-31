import 'package:intl/intl.dart';

final class AppDateFormatter {
  const AppDateFormatter._();

  static String fullDate(DateTime date, {String? locale}) {
    return DateFormat('EEEE, dd MMM yyyy', locale).format(date);
  }

  static String shortTime(DateTime date, {String? locale}) {
    return DateFormat('hh:mm a', locale).format(date);
  }
}
