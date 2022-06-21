import 'package:get/get.dart';

class OnBoardingController extends GetxController {
  final RxInt _current = 0.obs;
  late final int pageSize;

  setCurrent(int index){
    _current.value = index;
  }
  get current => _current;
}