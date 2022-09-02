import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/data/models/verification_user_model.dart';

class VerificationNameController extends GetxController {
  String _userName = '';
  final RxBool hasUserName = false.obs;

  late VerificationUserModel _model;

  @override
  void onInit() {
    super.onInit();
    _model = VerificationUserModel();
  }

  void updateName(String name) {
    _userName = name;
    hasUserName.value = _userName.isNotEmpty;
  }

  void next(){
    _model.name = _userName;
    Get.toNamed(Routes.verificationDetail, arguments: { 'model' : _model});
  }
}
