import 'package:get/get.dart';
import 'package:staika_app/domain/use_cases/price_calculator_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/16
/// Time: 11:16 오전
class SendPriceController extends GetxController {
  final PriceCalculatorUseCase useCase = PriceCalculatorUseCase();
  final double maxValue = 320.124;
  final RxString resultRx = RxString('0');

  void percentCalculator(String percent) {
    resultRx.value =
        useCase.percentageCalculator(maxPrice: maxValue.toString(), percent: percent).toString();
  }

  void dotCalculator() {
    resultRx.value = useCase.dotCalculator(currentValue: resultRx.value);
  }

  void lastStringRemove() {
    resultRx.value = useCase.lastStringRemove(currentValue: resultRx.value);
  }

  void addStringNumber(String input) {
    resultRx.value = useCase.addStringNumber(
        maxValue: maxValue.toString(), currentValue: resultRx.value, inputValue: input);
  }
  void initResultString(){
    resultRx.value = '0';
  }
}
