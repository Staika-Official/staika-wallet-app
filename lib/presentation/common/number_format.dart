import 'dart:math';

import 'package:intl/intl.dart';
import 'package:staika_app/core/constants/enums.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/13
/// Time: 3:47 오후
class NumberFormatUtil {
  static String getNumberToCommaFromCurrency(double value, Currency currency) {
    if (value == 0) {
      return '0';
    }

    late NumberFormat format;
    switch (currency) {
      case Currency.krw:
        format = NumberFormat('###,###,###,###');
        break;

      case Currency.usd:
        format = NumberFormat('###,###,###,###.##');
        break;
    }
    return format.format(value);
  }

  static String getDecimalNumber(int value, int decimals) {
    if (value == 0) {
      return '0';
    }
    return (value / pow(10, decimals)).toString();
  }

  static String getNumberToCommaFromDecimals(String value, int decimals) {
    if (double.parse(value) == 0) {
      return '0';
    }
    final StringBuffer sb = StringBuffer();
    if (decimals == 0) {
      sb.write('###,###,###,###');
    } else {
      sb.write('###,###,###,###.');
    }

    for (int i = 0; i < decimals; i++) {
      sb.write('#');
    }
    final NumberFormat format = NumberFormat(sb.toString());
    if (value.contains('.')) {
      return format.format(double.parse(value));
    }
    return format.format(double.parse(getDecimalNumber(int.parse(value), decimals)));
  }

  static String formatDecimalPlaces(double val, int decimalPlaces, {RoundType roundType = RoundType.round, bool isAutoDecimal = false}) {
    num mod = pow(10.0, decimalPlaces);

    double? formattedNumber;
    switch (roundType) {
      case RoundType.round:
        formattedNumber = ((val * mod).round().toDouble() / mod);
        break;
      case RoundType.ceil:
        formattedNumber = ((val * mod).ceilToDouble() / mod);
        break;
      case RoundType.floor:
        formattedNumber = ((val * mod).floorToDouble() / mod);
        break;
    }

    NumberFormat formatter;
    if (decimalPlaces != 0) {
      if (val == 0) {
        formatter = NumberFormat('0');
      } else {
        if (isAutoDecimal) {
          formatter = NumberFormat('#,##0.${"#" * decimalPlaces}');
        } else {
          formatter = NumberFormat('#,##0.${"0" * decimalPlaces}');
        }
      }
    } else {
      formatter = NumberFormat('#,###');
    }

    return formatter.format(formattedNumber);
  }

  static String formatDate(String? isoDateString) {
    if (isoDateString != null) {
      return DateFormat("yyyy.MM.dd HH:mm:ss").format(DateTime.parse(isoDateString).toLocal());
    } else {
      return '';
    }
  }

  static String removeTrailingZero(String number) {
    if (number == '0') return number;
    if (number.contains('.')) {
      List<String> parts = number.split('.');
      if (parts.length == 2) {
        String decimalPart = parts[1].replaceAll(RegExp(r'0+$'), '');
        return '${parts[0]}.${decimalPart.isEmpty ? '0' : decimalPart}';
      }
    }
    return number;
  }
}
