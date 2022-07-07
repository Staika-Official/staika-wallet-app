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
    required String boardType,
    required String status,
    required String title,
    required String writerName,
    required String email,
    required String content,
    required String readAllow,
    required String meta,
    required String reserved,
    required String attach,
    required int readCount,
    required int commentCount,
    required String ip,
    required String showStartDate,
    required String showEndDate,
    required int createdId,
    required String createdBy,
    required String createdDate,
    required String lastModifiedBy,
    required String lastModifiedDate,
  }) = _BoardPostsEntity;

  factory BoardPostsEntity.fromJson(Map<String, dynamic> json) => _$BoardPostsEntityFromJson(json);
}
