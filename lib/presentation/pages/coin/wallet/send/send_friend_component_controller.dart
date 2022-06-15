import 'package:get/get.dart';
import 'package:staika_app/data/models/send_friend_search_model.dart';
import 'package:staika_app/data/repositories/send_friend_search_repo_impl.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/10
/// Time: 11:16 오전
///
class SendFriendComponentController extends GetxController{
  final SendFriendSearchRepositoryImpl _impl = SendFriendSearchRepositoryImpl();
  final RxList<SendFriendSearchModel> friends = List<SendFriendSearchModel>.empty().obs;

  searchFriends(){
    friends.value = _impl.getFriendSearchData();
  }

}
