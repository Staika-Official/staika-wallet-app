/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/20
/// Time: 6:44 오후
/// 즐겨찾기를 위한 베이스 모델
abstract class SendBaseFavoriteModel {
  int idx;
  int viewType;
  bool isFavorite;
  String address;
  String memberEmail;
  String profileImage;
  String memberName;

  SendBaseFavoriteModel(
      {required this.idx,
        required this.viewType,
      required this.memberName,
      required this.isFavorite,
      required this.address,
      required this.memberEmail,
      required this.profileImage});
}
