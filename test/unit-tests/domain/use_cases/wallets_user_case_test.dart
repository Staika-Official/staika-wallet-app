import 'package:get/get.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:test/test.dart';

void main() {
  test('월넷 유즈 케이스 어카운트 + 가격 합치기 테스트', () {
    WalletsUseCase user = WalletsUseCase();

    user.getWalletModels().forEach((element) {
        print(element.toJson());
      });

    print(user.getTransactions().obs);
  });
}
