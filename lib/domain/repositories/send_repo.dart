
import 'package:staika_app/data/models/send_favorite_model.dart';
import 'package:staika_app/data/models/send_friend_search_model.dart';
import 'package:staika_app/data/models/send_recent_model.dart';
import 'package:staika_app/domain/entity/Favorites_entity.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/10
/// Time: 11:06 오전
abstract class SendRepository{
  List<SendFriendSearchModel> getFriendSearchData();
  Future<void> postFavorites(SendFavoriteModel favorite);
  Future<void> deleteFavorites(String address);
  Future<FavoritesEntity> getFavoritesEntity();
  List<SendRecentModel> getRecentList();
  List<SendRecentModel> getFavoriteList();
}