import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/repositories/term_repo_impl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class TermsController extends BaseGetXController {
  final TermRepositoryImpl _termRepositoryImpl = TermRepositoryImpl();
  final RxString termType = ''.obs;
  final Rx<BoardPostsEntity> term = Rx(BoardPostsEntity(id: -1, title: '', content: ''));
  final RxBool agreeMarketing = false.obs;

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list;
  }

  @override
  void onInit() {
    super.onInit();
    termType.value = Get.arguments['termCode'];
    getTerm();
  }

  void getTerm() {
    CancelToken cancelToken = CancelToken();
    _termRepositoryImpl.getTerm(token: cancelToken, boardTypes: [termType.value]).then((term) => this.term.update((termContents) {
          this.term.value = term;
        }));
  }

  void toggleSwitch(val) {
    agreeMarketing.value = val;
  }
}
