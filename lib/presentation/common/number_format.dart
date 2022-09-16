import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:staika_app/core/constants/enums.dart';
/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/13
/// Time: 3:47 오후
class NumberFormatUtil {
  static String getNumberToCommaFromCurrency(double value , Currency currency){
    if(value == 0){
      return '0';
    }
    late NumberFormat format;
    switch(currency){
      case Currency.krw:
        format = NumberFormat('###,###,###,###');
        break;

      case Currency.usd:
        format = NumberFormat('###,###,###,###.##');
        break;
    }
    return format.format(value);
  }
  static String getDecimalNumber(int value, int decimals){
    if (value == 0) {
      return '0';
    }
    String tempValue  = value.toString();
    if (tempValue.length != decimals) {
      final int count = decimals - tempValue.length;
      for (int i = 0; i < count; i++) {
        tempValue += '0';
      }
    }
    final StringBuffer stringBuffer = StringBuffer();
    final int index  = ((tempValue.length) - decimals);

    stringBuffer.write(tempValue.substring(0, index));
    stringBuffer.write('.');
    stringBuffer.write(tempValue.substring(index,tempValue.length-1));
    String temp = stringBuffer.toString();
    while(temp.endsWith('0')){
      temp = temp.substring(0,temp.length-1);
    }
    if (temp.endsWith('.')) {
      temp = temp.substring(0, temp.length-1);
    }
    return temp;
  }

  static String getNumberToCommaFromDecimals(String value ,int decimals){
    if(double.parse(value) == 0){
      return '0';
    }
    final StringBuffer sb = StringBuffer();
    sb.write('###,###,###,###.');
    for (int i = 0; i < decimals; i++) {
      sb.write('#');
    }
    final NumberFormat format = NumberFormat(sb.toString());
    if (value.contains('.')) {
      return format.format(double.parse(value));
    }
    return format.format(double.parse(getDecimalNumber(int.parse(value), decimals)));
  }
}