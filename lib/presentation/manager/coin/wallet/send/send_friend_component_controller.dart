import 'package:get/get.dart';
import 'package:staika_app/data/models/send_friend_search_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/send_usecase.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:16 오전
///
class SendFriendComponentController extends BaseGetXController
    implements SelectFavoriteImp<SendFriendSearchModel> {
  final RxList<SendFriendSearchModel> friends = List<SendFriendSearchModel>.empty().obs;
  final RxString searchKeyword = RxString('');
  final SendUseCase _sendUseCase = SendUseCase();

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
   return list..add(_sendUseCase);
  }

  @override
  void onReady() {
    super.onReady();
    searchFriends();
  }

  @override
  void onInit() {
    super.onInit();
    ///friends 이 변경되고 1초간 변화가 없을 때 호출
    debounce(searchKeyword, (_) => _filterData(), time: const Duration(seconds: 1));
  }

  searchFriends() {
    friends.value =_sendUseCase.getFriendSearchList();
  }

  setEditText(String text) {
    searchKeyword.value = text;
  }

  _filterData() {
    // if(searchKeyword.isEmpty){
    //   return;
    // }
    friends.value = _sendUseCase.searchKeyWord(searchKeyword.value);
  }

  @override
  selectFavorite(SendFriendSearchModel item) {
    friends.value = _sendUseCase.selectFavorite(friends, item);
  }


}
