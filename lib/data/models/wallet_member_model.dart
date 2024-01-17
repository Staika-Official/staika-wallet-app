import 'package:json_annotation/json_annotation.dart';

part 'wallet_member_model.g.dart';

@JsonSerializable(explicitToJson: true)
class WalletMemberModel {
  int? favoriteUserId;
  int? favoriteId;
  String? favoriteName;
  String? address;
  String? email;
  String? nickname;
  String? profileImageUrl;

  WalletMemberModel({
    this.favoriteUserId,
    this.favoriteId,
    this.favoriteName,
    this.address,
    this.email,
    this.nickname,
    this.profileImageUrl,
  });

  factory WalletMemberModel.fromJson(Map<String, dynamic> json) => _$WalletMemberModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletMemberModelToJson(this);
}
