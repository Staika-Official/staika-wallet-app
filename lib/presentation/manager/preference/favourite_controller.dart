import 'package:get/get.dart';

class FavouriteController extends GetxController {
  final RxBool favourite = true.obs;
  final RxString nickname = ''.obs;
  final RxString walletAddress = ''.obs;

  void toggleFavourite() {
    favourite.value = !favourite.value;
  }
}
