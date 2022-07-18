import 'package:staika_app/presentation/common/number_format.dart';
import 'package:test/test.dart';

void main() {
  test('소수점 테스트', () {
    var a = NumberFormatUtil();
    expect('43,377.7055', a.getNumberToWon(43377.705526130696, 4));
  });
}
