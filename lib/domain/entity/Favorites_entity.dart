import 'package:freezed_annotation/freezed_annotation.dart';

part 'Favorites_entity.freezed.dart';
part 'Favorites_entity.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/20
/// Time: 12:13 오후
@freezed
class FavoritesEntity with _$FavoritesEntity {
  const factory FavoritesEntity({
    required List<FavoriteEntity> favorites,
    required List<RecentEntity> recentEntries,
  }) = _FavoritesEntity;

  factory FavoritesEntity.fromJson(Map<String, dynamic> json) => _$FavoritesEntityFromJson(json);
}

@freezed
class FavoriteEntity with _$FavoriteEntity {
  const factory FavoriteEntity({
    @Default('') String address,
    @Default('') String memberIcon,
    @Default('') String memberName,
    @Default('') String memberEmail,
  }) = _Favorite;

  factory FavoriteEntity.fromJson(Map<String, dynamic> json) => _$FavoriteEntityFromJson(json);
}

@freezed
class RecentEntity with _$RecentEntity {
  const factory RecentEntity({
    @Default('') String address,
    @Default('') String memberIcon,
    @Default('') String memberName,
    @Default('') String memberEmail,
    @Default('') String favoritesName,
  }) = _RecentEntity;

  factory RecentEntity.fromJson(Map<String, dynamic> json) => _$RecentEntityFromJson(json);
}
