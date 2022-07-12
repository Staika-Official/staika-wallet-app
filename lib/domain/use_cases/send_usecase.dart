import 'package:staika_app/data/models/send_base_favorite_model.dart';
import 'package:staika_app/data/models/send_favorite_model.dart';
import 'package:staika_app/data/models/send_friend_search_model.dart';
import 'package:staika_app/data/models/send_recent_model.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';


/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/20
/// Time: 4:38 오후
class SendUseCase extends BaseUseCase{
  final SendRepositoryImpl _impl = SendRepositoryImpl();
  late List<SendFriendSearchModel> _originalFriends;

  List<SendFriendSearchModel> getFriendSearchList() {
    _originalFriends = _impl.getFriendSearchData();
    return _originalFriends;
  }
  List<SendRecentModel> getRecentList(){
    return _impl.getRecentList();
  }
  List<SendRecentModel> getFavoriteList(){
    return _impl.getFavoriteList();
  }

  List<T> selectFavorite<T extends SendBaseFavoriteModel>(List<T>lists, T item) {
    ///API 통신 데이터 전송
    item.isFavorite ? _removeFavorite(item.address) : _addFavorite(item.address, item.memberName);
    /// UI data 갱신
    return lists.map((e) {
      if (e.idx == item.idx) {
        e.isFavorite = !item.isFavorite;
      }
      return e;
    }).toList();
  }

  _addFavorite(String address, String favoritesName) {
    final SendFavoriteModel model =
        SendFavoriteModel(address: address, favoritesName: favoritesName);
    _impl.postFavorites(model);
  }

  _removeFavorite(String address) {
    _impl.deleteFavorites(address);
  }

  List<SendFriendSearchModel> searchKeyWord(String keyWord) {
    return _originalFriends.where((p0) => p0.memberEmail.contains(keyWord)).toList();
  }
}
