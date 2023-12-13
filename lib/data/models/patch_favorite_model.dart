import 'package:json_annotation/json_annotation.dart';

part 'patch_favorite_model.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/20
/// Time: 3:31 오후
@JsonSerializable()
class PatchFavoriteModel {
  final String favoriteId;
  final String address;
  final String favoriteName;

  PatchFavoriteModel({
    required this.favoriteId,
    required this.address,
    required this.favoriteName,
  });

  factory PatchFavoriteModel.fromJson(Map<String, dynamic> json) => _$PatchFavoriteModelFromJson(json);

  Map<String, dynamic> toJson() => _$PatchFavoriteModelToJson(this);
}
