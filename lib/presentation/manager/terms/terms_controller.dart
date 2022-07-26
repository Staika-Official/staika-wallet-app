import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/repositories/board_post_impl.dart';
import 'package:staika_app/data/repositories/term_repo_impl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class TermsController extends BaseGetXController {
  final BoardPostRepositoryImpl _boardPostRepositoryImpl = BoardPostRepositoryImpl();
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
    termType.value = Get.arguments['termType'] ?? '';
    getTerm();
  }

  void getTerm() {
    if (termType.value.isEmpty) {
      BoardPostsEntity term = BoardPostsEntity.fromJson(Get.arguments['term'].toJson());
      this.term.value = term;
    } else {
      CancelToken cancelToken = CancelToken();
      _boardPostRepositoryImpl.getPosts(token: cancelToken, boardTypes: termType.value).then((term) => this.term.update((termContents) {
            this.term.value = term.first;
          }));
    }
  }

  void toggleSwitch(val) {
    agreeMarketing.value = val;
  }
}
