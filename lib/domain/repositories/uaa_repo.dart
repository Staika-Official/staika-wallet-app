import 'package:dio/dio.dart';
import 'package:staika_app/domain/entity/uaa_user_entity.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/07
/// Time: 6:59 오후
abstract class UaaAccountRepository {
  Future<UserEntity> getUaaAccount(CancelToken token);
}