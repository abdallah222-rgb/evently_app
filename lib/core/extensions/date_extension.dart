import 'package:intl/intl.dart';

extension DateMonth on DateTime {
  String get getMonth {
    DateFormat formatter = DateFormat('MMMM');
    return formatter.format(this);
  }

  String get toFormattedDate {
    DateFormat formatter = DateFormat('dd / MM / yyyy');
    return formatter.format(this);
  }

  String get toFormattedTime {
    DateFormat formatter = DateFormat('hh:mm a'); // 12-hour with AM/PM
    return formatter.format(this);
  }
}
