import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';

class OnBoardingController extends GetxController {
  final RxInt _current = 0.obs;
  late final int pageSize;
  RxList<double> ops = [1.0, 0.0, 0.0].obs;
  RxList<double> offsets = [0.0, 0.0, 0.0].obs;
  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();

  OnBoardingController() {
    pageSize = imgList.length;
  }

  final List<Map<String, String>> _content = [
    {'title': 'Decentalized\nAssets,', 'content': Lang.current.easy_sign_up},
    {'title': 'Integrated\nManagement,', 'content': Lang.current.quick_transaction},
    {'title': 'Staika focuses\non these problems,', 'content': Lang.current.secure_asset_management}
  ];

  final List<Map<String, dynamic>> imgList = [
    {
      'path': 'assets/images/onboarding_1.png',
      'height': 250.0,
    },
    {
      'path': 'assets/images/onboarding_2.png',
      'height': 310.0,
    },
    {
      'path': 'assets/images/onboarding_3.png',
      'height': 275.0,
    },
  ];

  Map getText(int index) {
    return _content[index];
  }

  setValue(double op) {
    if (op > 0 && op < 1) {
      ops[0] = 1 - op;
      ops[1] = op;
    } else if (op > 1 && op < 2) {
      ops[1] = 2 - op;
      ops[2] = -1 + op;
    }

    if (op == 0.0) {
      ops[0] = 1;
      ops[1] = ops[2] = 0;
    } else if (op == 1.0) {
      ops[1] = 1;
      ops[0] = ops[2] = 0;
    } else if (op == 2.0) {
      ops[2] = 1;
      ops[0] = ops[1] = 0;
    }
  }

  setCurrent(int index) {
    _current.value = index;
  }

  get current => _current;

  void nextStep() {
    localSaveUseCase.saveSignInStep(step: SignInStep.terms);
    Get.toNamed(Routes.webWallet);
  }
}
