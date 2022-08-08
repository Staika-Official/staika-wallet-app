import 'package:staika_app/presentation/common/number_format.dart';
import 'package:test/test.dart';

void main() {
  test('소수점 테스트', () {
    // expect('50019.275753394875', NumberFormatUtil.getNumberToWon(double.parse('0')+ 50019.275753394875, 4));
    // expect(true, 0.0 == 0);
    final Map<String, dynamic> tempMap = {
      'cursor': '',
      'size': 5,
    }..removeWhere((key, value) => value == '');

    tempMap.keys.forEach((element) {print(element);});
  });
}
