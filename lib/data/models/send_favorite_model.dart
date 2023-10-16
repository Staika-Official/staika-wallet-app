import 'package:json_annotation/json_annotation.dart';

part 'send_favorite_model.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/20
/// Time: 3:31 오후
@JsonSerializable()
class SendFavoriteModel {
  final String userId;
  final String address;
  final String favoritesName;

  SendFavoriteModel({
    required this.userId,
    required this.address,
    required this.favoritesName,
  });

  factory SendFavoriteModel.fromJson(Map<String, dynamic> json) => _$SendFavoriteModelFromJson(json);

  Map<String, dynamic> toJson() => _$SendFavoriteModelToJson(this);
}
