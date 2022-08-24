import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:staika_app/core/constants/enums.dart';
/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/13
/// Time: 3:47 오후
class NumberFormatUtil {
  static String getNumberToCommaFromCurrency(double value , Currency currency){
    late NumberFormat format;

    switch(currency){
      case Currency.krw:
        format =  NumberFormat('###,###,###,###');
        break;

      case Currency.usd:
        format =  NumberFormat('###,###,###,###.##');
        break;
    }
    if(value == 0){
      return '0';
    }
    return format.format(value);
  }
  static String getDecimalNumber(int value, int decimals){
    final StringBuffer stringBuffer = StringBuffer();
    final int index  = ((value.toString().characters.length) - decimals);
    stringBuffer.write(value.toString().substring(0, index));
    stringBuffer.write('.');
    stringBuffer.write(value.toString().substring(index,value.toString().length-1));
    String temp = stringBuffer.toString();
    while(temp.endsWith('0')){
      temp = temp.substring(0,temp.length-1);
    }
    if (temp.endsWith('.')) {
      temp = temp.substring(0, temp.length-1);
    }
    return temp;
  }

  static String getNumberToCommaFromDecimals(int value ,int decimals){
    final StringBuffer sb = StringBuffer();
    sb.write('###,###,###,###.');
    for (int i = 0; i < decimals; i++) {
      sb.write('#');
    }
    final NumberFormat format = NumberFormat(sb.toString());

    if(value == 0){
      return '0';
    }
    return format.format(double.parse(getDecimalNumber(value, decimals)));
  }

  static String getNumberToCommaFromDecimalsDouble(double value ,int decimals){
    final StringBuffer sb = StringBuffer();
    sb.write('###,###,###,###.');
    for (int i = 0; i < decimals; i++) {
      sb.write('#');
    }
    final NumberFormat format = NumberFormat(sb.toString());

    if(value == 0){
      return '0';
    }
    return format.format(value);
  }
}