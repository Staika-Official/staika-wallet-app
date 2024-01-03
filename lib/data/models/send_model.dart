import 'package:json_annotation/json_annotation.dart';
import 'package:staika_app/core/constants/enums.dart';

part 'send_model.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/20
/// Time: 6:44 오후
/// 즐겨찾기를 위한 베이스 모델
@JsonSerializable(explicitToJson: true)
class SendModel {
  int idx;
  int viewType;
  bool isFavorite;
  int? favoriteId;
  String? favoriteName;
  String email;
  String nickname;
  String profileImageUrl;
  String publicKey;
  WhereFromSelectMemberType whereType;
  String? platform;

  SendModel(
      {this.idx = -1,
      this.viewType = 0,
      this.isFavorite = false,
      this.favoriteId,
      this.favoriteName,
      this.email = '',
      this.nickname = '',
      this.profileImageUrl = '',
      this.publicKey = '',
      this.whereType = WhereFromSelectMemberType.none,
      this.platform = 'WALLET'});

  factory SendModel.fromJson(Map<String, dynamic> json) => _$SendModelFromJson(json);
  Map<String, dynamic> toJson() => _$SendModelToJson(this);
}
