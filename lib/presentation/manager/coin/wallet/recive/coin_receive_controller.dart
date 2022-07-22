import 'package:get/get.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/08
/// Time: 6:30 오후
class CoinReceiveController extends GetxController {
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();
  final RxString publicKey = ''.obs;

  @override
  void onInit() async {
    publicKey.value = (await _localSaveUseCase.loadPublicKey())!;
    super.onInit();
  }
}
