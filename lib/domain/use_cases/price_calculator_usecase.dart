import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/presentation/common/number_format.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/28
/// Time: 10:17 오전
class PriceCalculatorUseCase {
  String percentageCalculator({required String maxPrice, required String percent}) {
    int dot = maxPrice.indexOf('.');
    dot = dot == -1 ? 0 : dot;

    if (double.parse(percent) == 100) {
      return NumberFormatUtil.removeTrailingZero(maxPrice);
    }

    return NumberFormatUtil.removeTrailingZero((double.parse(maxPrice) * (double.parse(percent) / 100)).toStringAsFixed(9));
  }

  String dotCalculator({required String currentValue}) {
    if (currentValue == '0') {
      return '0.';
    }
    if (currentValue.contains('.')) {
      return currentValue;
    }
    return '$currentValue' '.';
  }

  String lastStringRemove({required String currentValue}) {
    if (currentValue.isEmpty) {
      return currentValue;
    }
    final String tempValue = currentValue.substring(0, currentValue.length - 1);
    return tempValue.isEmpty ? '0' : tempValue;
  }

  String addStringNumber({required String transferableBalance, required String currentValue, required String inputValue, required int decimals}) {
    if (currentValue == '0') {
      if (double.parse(transferableBalance) >= double.parse(inputValue)) {
        return inputValue;
      }
      return transferableBalance;
    }

    ///현재 값이 최대값 보다 클때
    final String sumValue = '$currentValue$inputValue';
    var decimalCount = (transferableBalance.indexOf('.') + decimals) + 1;
    if (double.parse(transferableBalance) <= (double.parse(sumValue))) {
      return transferableBalance;
    }

    try {
      return sumValue.substring(0, decimalCount);
    } catch (e) {
      return sumValue;
    }
  }

  String priceTransaction({required String currentValue, required String oneTokenPrice, required Currency currency}) {
    if (double.parse(currentValue) == 0) {
      return '0';
    }
    return NumberFormatUtil.getNumberToCommaFromCurrency((double.parse(currentValue) * double.parse(oneTokenPrice.replaceAll(',', ''))), currency);
  }

  String balanceTransaction({required String transferableBalance, required String initAmount, required String currentValue, required int decimals}) {
    if (double.parse(currentValue) == 0) {
      return NumberFormatUtil.getNumberToCommaFromDecimals(initAmount, decimals);
    }
    final result = (double.parse(transferableBalance) - double.parse(currentValue));
    return NumberFormatUtil.getNumberToCommaFromDecimals(result.toString(), decimals);
  }
}
