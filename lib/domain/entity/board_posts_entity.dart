import 'package:freezed_annotation/freezed_annotation.dart';

part 'board_posts_entity.freezed.dart';
part 'board_posts_entity.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/06
/// Time: 3:19 오후
@freezed
class BoardPostsEntity with _$BoardPostsEntity {
  const factory BoardPostsEntity({
    required int id,
    @Default('') String boardType,
    @Default('') String status,
    required String title,
    @Default('') String writerName,
    @Default('') String email,
    required String content,
    @Default('') String readAllow,
    @Default('') String meta,
    @Default('') String reserved,
    @Default('') String attach,
    @Default(0) int readCount,
    @Default(0) int commentCount,
    @Default('') String ip,
    @Default('') String showStartDate,
    @Default('') String showEndDate,
    @Default(0) int createdId,
    @Default('') String createdBy,
    @Default('') String createdDate,
    @Default('') String lastModifiedBy,
    @Default('') String lastModifiedDate,
  }) = _BoardPostsEntity;

  factory BoardPostsEntity.fromJson(Map<String, dynamic> json) => _$BoardPostsEntityFromJson(json);
}
