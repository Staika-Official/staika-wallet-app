import 'package:staika_app/data/models/send_recent_model.dart';
import 'package:staika_app/domain/repositories/send_recent_repo.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/10
/// Time: 11:41 오전
class SendRecentRepositoryImpl implements SendRecentRepository {
  @override
  List<SendRecentModel> getRecentList() {

    return [SendRecentModel(viewType: 1,address: 'asdqlksxv0192839r502028382901...',profile: 'assets/images/bit_img.png'),
      SendRecentModel(viewType: 2,address: 'sdkjasjkfjskjalaQSXSFJAsjk1234sDEFSA...',profile: 'assets/images/bit_img.png'),
      SendRecentModel(viewType: 3,name: '강민주2님',email: 'acda@aslfkjsdf.com',profile: 'assets/images/ether.png'),];
  }

}