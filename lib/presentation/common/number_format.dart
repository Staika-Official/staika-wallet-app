import 'package:intl/intl.dart';
/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/13
/// Time: 3:47 오후
class NumberFormatUtil {
  static String getNumberToWon(double value , int decimals){
    StringBuffer sb = StringBuffer();
    for (int i = 0; i < decimals; i++) {
      if(i == decimals-1){
        sb.write('#');
        break;
      }
      sb.write(0);
    }
    var f = NumberFormat('###,###,###,###.${sb.toString()}');
    if(value == 0){
      return '0';
    }
    return f.format(value);
  }
}