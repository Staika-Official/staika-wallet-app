import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/data/models/verification_user_model.dart';
import 'package:rxdart/rxdart.dart' as RX;

class VerificationNameController extends GetxController {
  final RxString _userName = ''.obs;
  final Rx<Nationality> nationality = Nationality.none.obs;
  final RxBool isValidNext = false.obs;

  late VerificationUserModel _model;

  @override
  void onInit() {
    super.onInit();
    _model = VerificationUserModel();

    isValidNext.bindStream(RX.CombineLatestStream.combine2<String, Nationality, bool>(
        _userName.stream,
        nationality.stream,
        (a, b) => a.isNotEmpty && b != Nationality.none)
    );
  }

  void updateName(String name) {
    _userName.value = name;
  }

  void updateNationality(Nationality nationality){
    this.nationality.value = nationality;
  }

  void next(){
    _model.name = _userName.value;
    _model.isForeigner = nationality.value.isForeigner;
    Get.toNamed(Routes.verificationDetail, arguments: { 'model' : _model});
  }
}
