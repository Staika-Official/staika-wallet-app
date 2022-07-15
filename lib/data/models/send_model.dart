import 'package:json_annotation/json_annotation.dart';
part 'send_model.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/20
/// Time: 6:44 오후
/// 즐겨찾기를 위한 베이스 모델
@JsonSerializable()
class SendModel {
  int idx;
  int viewType;
  bool isFavorite;
  int favoritesId;
  String favoritesName;
  String email;
  String nickname;
  String profileImageUrl;
  String publicKey;
  int userId;
  int walletId;
  String walletName;

  SendModel(
      {this.idx = -1,
      this.viewType = 0,
      this.isFavorite = false,
      this.favoritesId = -1,
      this.favoritesName = '',
      this.email = '',
      this.nickname = '',
      this.profileImageUrl = '',
      this.publicKey = '',
      this.userId = -1,
      this.walletId = -1,
      this.walletName = ''});

  factory SendModel.fromJson(Map<String, dynamic> json) => _$SendModelFromJson(json);
  Map<String, dynamic> toJson() => _$SendModelToJson(this);
}
