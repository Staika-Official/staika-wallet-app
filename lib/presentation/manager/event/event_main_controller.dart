import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/repositories/board_post_impl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 10:45 오전
class EventMainController extends BaseGetXController {
  final BoardPostRepositoryImpl _boardPostImpl = BoardPostRepositoryImpl();

  RxList<BoardPostsEntity> eventList = List<BoardPostsEntity>.empty().obs;

  @override
  void onInit() {
    getPostList();
    super.onInit();
  }

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list;
  }

  void getPostList() async {
    CancelToken cancelToken = CancelToken();
    await _boardPostImpl.getPosts(token: cancelToken, boardTypes: 'EVENT').then((list) => eventList.value = list);
  }
}
