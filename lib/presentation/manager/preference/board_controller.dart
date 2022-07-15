import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/repositories/board_post_impl.dart';

import 'package:staika_app/domain/entity/board_posts_entity.dart';

class BoardController extends GetxController {
  final BoardPostRepositoryImpl _boardPostImpl = BoardPostRepositoryImpl();
  final RxString boardType = ''.obs;
  final RxInt selectedItem = 0.obs;
  RxString get boardName {
    if (boardType.value == 'NOTICE') {
      return '공지사항'.obs;
    } else {
      return 'FAQ'.obs;
    }
  }

  RxList<BoardPostsEntity> boardList = List<BoardPostsEntity>.empty().obs;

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
    CancelToken  cancelToken = CancelToken();
    _boardPostImpl.getPosts(token: cancelToken,boardType: boardType.value).then((list) => boardList.value = list);
  }

  void toggleItems(newState, index) {
    if (newState) {
      selectedItem.value = index;
    } else {
      selectedItem.value = -1;
    }
  }
}
