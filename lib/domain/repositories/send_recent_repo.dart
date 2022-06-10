import 'package:staika_app/data/models/send_recent_model.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/10
/// Time: 11:40 오전
abstract class SendRecentRepository{
  List<SendRecentModel> getRecentList();
}