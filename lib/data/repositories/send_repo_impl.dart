import 'package:staika_app/data/models/send_favorite_model.dart';
import 'package:staika_app/data/models/send_friend_search_model.dart';
import 'package:staika_app/data/models/send_recent_model.dart';
import 'package:staika_app/data/repositories/base_repository_jmpl.dart';
import 'package:staika_app/domain/entity/Favorites_entity.dart';
import 'package:staika_app/domain/repositories/send_repo.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/10
/// Time: 11:13 오전
/// 
class SendRepositoryImpl extends BaseRepositoryImpl implements SendRepository{

  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  List<SendFriendSearchModel> getFriendSearchData() {
    
    return [SendFriendSearchModel(idx: 0,profileImage: 'assets/images/ether.png', memberName: '당근이 아빠님', memberEmail: 'acda@aslfkjsdf.com', address: ''),
      SendFriendSearchModel(idx: 1,profileImage: 'assets/images/sola.png', memberName: '강민주1님', memberEmail: 'acda@aslfkjsdf.com', address: ''),
      SendFriendSearchModel(idx: 2,profileImage: 'assets/images/bit_img.png', memberName: '강민주2님', memberEmail: 'acda@aslfkjsdf.com', address: ''),
      SendFriendSearchModel(idx: 3,profileImage: 'assets/images/ripal.png', memberName: '강민주3님', memberEmail: 'acda@aslfkjsdf.com', address: ''),
    ];
  }

  @override
  Future<void> postFavorites(SendFavoriteModel favorite) async {
    ///ex
    // getAPIClient(needToken: true).postFavorites(favorite);

  }


  @override
  Future<void> deleteFavorites(String address) async{
    // getAPIClient(needToken: true).deleteFavorites(address);

  }

  ///최근 조회 UI에 사용될 모델
  @override
  List<SendRecentModel> getRecentList() {
    return [SendRecentModel(idx: 1,viewType: 1,address: 'asdqlksxv0192839r502028382901...',profileImage: 'assets/images/bit_img.png'),
      SendRecentModel(idx: 2,viewType: 2,address: 'sdkjasjkfjskjalaQSXSFJAsjk1234sDEFSA...',profileImage: 'assets/images/bit_img.png'),
      SendRecentModel(idx: 3,viewType: 3,memberName: '강민주2님',memberEmail: 'acda@aslfkjsdf.com',profileImage: 'assets/images/ether.png'),];
  }


  ///실제 즐겨찾기 및 최근조회 API Data
  @override
  Future<FavoritesEntity> getFavoritesEntity() {
    return Future.value(const FavoritesEntity(favorites: [const FavoriteEntity()],recentEntries: [RecentEntity()]));

  }


  ///즐겨찾기 UI에 사용될 모델
  @override
  List<SendRecentModel> getFavoriteList() {
    return [SendRecentModel(idx: 1,viewType: 1,address: 'asdqlksxv0192839r502028382901...',profileImage: 'assets/images/bit_img.png'),
      SendRecentModel(idx: 2,viewType: 3,memberName:'당근이 아빠님',memberEmail: 'acda@aslfkjsdf.com',profileImage: 'assets/images/bit_img.png'),
      SendRecentModel(idx: 3,viewType: 3,memberName: '강민주2님',memberEmail: 'acda@aslfkjsdf.com',profileImage: 'assets/images/ether.png'),];
  }
  
} 