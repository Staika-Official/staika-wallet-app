import 'package:intl/intl.dart';
import 'package:staika_app/core/constants/enums.dart';
/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/13
/// Time: 3:47 오후
class NumberFormatUtil {
  static String getNumberToWon(double value , Currency currency){
    StringBuffer sb = StringBuffer();
    var f = NumberFormat('###,###,###,###.${sb.toString()}');

    switch(currency){
      case Currency.krw:
        f =  NumberFormat('###,###,###,###');
        break;

      case Currency.usd:
        f =  NumberFormat('###,###,###,###.##');
        break;
    }
    if(value == 0){
      return '0';
    }
    return f.format(value);
  }
}