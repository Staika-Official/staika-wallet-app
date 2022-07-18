import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kakao_flutter_sdk/kakao_flutter_sdk.dart';
import 'package:logger/logger.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/response_status.dart';
import 'package:staika_app/data/models/sign_in_social_model.dart';
import 'package:staika_app/data/repositories/login_repo_impl.dart';
import 'package:staika_app/data/repositories/shared_pref.dart';
import 'package:staika_app/data/repositories/uaa_repo_impl.dart';
import 'package:staika_app/domain/entity/token_entity.dart';
import 'package:staika_app/domain/entity/uaa_user_entity.dart';
import 'package:staika_app/domain/repositories/login_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/social_login.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

class LoginUseCase extends BaseUseCase {
  final LoginRepository repository = LoginRepositoryImpl();
  final UaaAccountRepoImpl _uaaAccountRepo = UaaAccountRepoImpl();

  Future<LoginStatus> login(SocialType type, LocalSaveUseCase localSaveUseCase) async {
    final String token = await SocialLoginFactory().getSocialObject(type).getToken();
    final Completer<LoginStatus> completer = Completer();

    if (token.isNotEmpty) {
      String? fcmToken = await localSaveUseCase.loadFcmToken();
      log('id = $token');

      if (type == SocialType.TEST) {
        localSaveUseCase.saveAccessToken(accessToken: SocialType.TEST.accessToken);
        localSaveUseCase.saveRefreshToken(refreshToken: SocialType.TEST.refreshToken);
        helper.execute<UserEntity>((cancelToken) => _uaaAccountRepo.getUaaAccount(cancelToken), (value) {
          localSaveUseCase.saveUaaID(id: value.id.toString());
          localSaveUseCase.saveNickname(nickname: value.nickname.toString());
          localSaveUseCase.saveEmail(email: value.email.toString());
          completer.complete(LoginStatus.created);
        });

        return completer.future;
      }

      PackageInfo info = await PackageInfo.fromPlatform();
      final SignInSocialModel signInSocialModel =
          SignInSocialModel(fcmToken: fcmToken ??= '', provider: type.name, token: token, deviceId: 'deviceId', appVersion: info.version, platform: Platform.isAndroid ? 'Android' : 'iOS');
      helper.execute<TokenEntity>((cancelToken) => repository.sendToken(cancelToken, signInSocialModel), (data) {
        localSaveUseCase.saveAccessToken(accessToken: data.accessToken);
        localSaveUseCase.saveRefreshToken(refreshToken: data.refreshToken);

        helper.execute<UserEntity>((cancelToken) => _uaaAccountRepo.getUaaAccount(cancelToken), (value) {
          localSaveUseCase.saveUaaID(id: value.id.toString());
          localSaveUseCase.saveNickname(nickname: value.nickname.toString());
          localSaveUseCase.saveEmail(email: value.email.toString());

          if (data.statusCode == ResponseStatus.success) {
            completer.complete(LoginStatus.success);
          } else if (data.statusCode == ResponseStatus.created) {
            completer.complete(LoginStatus.created);
          }
        }, error: (p0) {
          print('getUaaAccount error = $p0');
          completer.complete(LoginStatus.failed);
        });
      }, error: (p0) {
        print('sendToken error = $p0');
        completer.complete(LoginStatus.failed);
      });
    } else {
      completer.complete(LoginStatus.failed);
    }
    return completer.future;
  }
}
