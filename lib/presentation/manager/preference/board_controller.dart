import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/repositories/board_post_impl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class BoardController extends BaseGetXController {
  final BoardPostRepositoryImpl _boardPostImpl = BoardPostRepositoryImpl();
  final RxString boardType = ''.obs;
  final RxInt selectedItem = 0.obs;
  RxString get boardName {
    if (boardType.value == 'NOTICE') {
      return Lang.current.notice.obs;
    } else {
      return 'FAQ'.obs;
    }
  }

  RxList<BoardPostsEntity> boardList = List<BoardPostsEntity>.empty().obs;

  @override
  List<BaseUseCase> creationUseCase() {
    return List.empty();
  }

  @override
  void onInit() {
    boardType.value = Get.arguments['boardType'];
    getPostList();
    super.onInit();
  }

  @override
  void onClose() {
    boardList.value = [];
    super.onClose();
  }

  void getPostList() {
    CancelToken cancelToken = CancelToken();
    String lang = Get.locale!.languageCode;
    _boardPostImpl.getPosts(token: cancelToken, boardTypes: boardType.value, lang: lang).then((list) => boardList.value = list, onError: (error) => sendErrorMessage(error));
  }

  void toggleItems(newState, index) {
    if (newState) {
      selectedItem.value = index;
    } else {
      selectedItem.value = -1;
    }
  }
}
