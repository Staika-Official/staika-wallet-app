import 'package:staika_app/domain/use_cases/price_calculator_usecase.dart';
import 'package:test/test.dart';

void main() {
  late PriceCalculatorUseCase useCase;

  setUpAll(() {
    useCase = PriceCalculatorUseCase();
  });

  group('퍼센트 계산하기 기능', () {
    test('25 퍼센트 계산하기', () {
      expect(25.toString(), useCase.percentageCalculator(maxPrice: '100', percent: '25').toString());
    });
    test('50 퍼센트 계산하기', () {
      expect(160.062, useCase.percentageCalculator(maxPrice: '320.124', percent: '50'));
    });
    test('75 퍼센트 계산하기', () {
      expect(75, useCase.percentageCalculator(maxPrice: '100', percent: '75'));
    });
    test('100 퍼센트 계산하기', () {
      expect(100, useCase.percentageCalculator(maxPrice: '100', percent: '100'));
    });
    test('200 퍼센트 계산하기', () {
      expect(160.062, useCase.percentageCalculator(maxPrice: '320.124', percent: '50'));
    });
  });

  group('점 계산하기 기능', () {
    test('초기 0일때  계산하기', () {
      expect('0.', useCase.dotCalculator(currentValue: '0'));
    });

    test('값이있고 점일때 계산하기', () {
      expect('1.', useCase.dotCalculator(currentValue: '1'));
    });

    test('값이있고 점도 있고 점을 누를때 계산하기', () {
      expect('11.2', useCase.dotCalculator(currentValue: '11.2'));
    });
  });

  group('빽 스페이스 기능', () {
    test('값이 있을시 지우기 기능', () {
      expect('11.', useCase.lastStringRemove(currentValue: '11.2'));
    });

    test('값이 있으나 지웟을겨우 빈값일경우 지우기 기능', () {
      expect('0', useCase.lastStringRemove(currentValue: '1'));
    });

    test('값이 있으나 지웟을겨우 지울수 없는경우', () {
      expect('0', useCase.lastStringRemove(currentValue: '5'));
    });
  });

  group('넘버 기능테스트', () {
    test('1입력', () {
      expect('11', useCase.addStringNumber(transferableBalance: '99', currentValue: '1', inputValue: '1', decimals: 0));
      expect('99', useCase.addStringNumber(transferableBalance: '99', currentValue: '98', inputValue: '1', decimals: 0));
      expect('111', useCase.addStringNumber(transferableBalance: '111', currentValue: '22', inputValue: '1', decimals: 0));
    });

    test('2입력', () {
      expect('12', useCase.addStringNumber(transferableBalance: '99', currentValue: '1', inputValue: '2', decimals: 0));
      expect('99', useCase.addStringNumber(transferableBalance: '99', currentValue: '98', inputValue: '2', decimals: 0));
      expect('98.2', useCase.addStringNumber(transferableBalance: '999', currentValue: '98.', inputValue: '2', decimals: 0));
    });
  });
}
