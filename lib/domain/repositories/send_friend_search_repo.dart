import 'package:staika_app/data/models/send_friend_search_model.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/10
/// Time: 11:06 오전
abstract class SendFriendSearchRepository{
  List<SendFriendSearchModel> getFriendSearchData();
}