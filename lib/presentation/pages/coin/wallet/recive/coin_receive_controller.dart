import 'package:get/get.dart';
import 'package:staika_app/data/repositories/get_qr_code_repo_impl.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/08
/// Time: 6:30 오후
class CoinReceiveController extends GetxController {
  final GetQRCodeDataRepositoryImpl _impl = GetQRCodeDataRepositoryImpl();
  final RxString rxQRCodeData = ''.obs;

  void getQRData() {
    rxQRCodeData.value = _impl.getQRCodeData().qrCodeData;

  }
}