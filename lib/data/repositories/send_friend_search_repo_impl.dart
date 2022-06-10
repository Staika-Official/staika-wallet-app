import 'package:staika_app/data/models/send_friend_search_model.dart';
import 'package:staika_app/domain/repositories/send_friend_search_repo.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/10
/// Time: 11:13 오전
/// 
class SendFriendSearchRepositoryImpl implements SendFriendSearchRepository{
  
  @override
  List<SendFriendSearchModel> getFriendSearchData() {
    
    return [SendFriendSearchModel(profileImage: 'assets/images/ether.png', name: '당근이 아빠님', email: 'acda@aslfkjsdf.com'),
      SendFriendSearchModel(profileImage: 'assets/images/sola.png', name: '강민주1님', email: 'acda@aslfkjsdf.com'),
      SendFriendSearchModel(profileImage: 'assets/images/bit_img.png', name: '강민주2님', email: 'acda@aslfkjsdf.com'),
      SendFriendSearchModel(profileImage: 'assets/images/ripal.png', name: '강민주3님', email: 'acda@aslfkjsdf.com'),
    ];
  }
  
} 