import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kakao_flutter_sdk/kakao_flutter_sdk.dart';
import 'package:logger/logger.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/models/sign_in_social_model.dart';
import 'package:staika_app/data/repositories/login_repo_impl.dart';
import 'package:staika_app/data/repositories/shared_pref.dart';
import 'package:staika_app/domain/entity/token_entity.dart';
import 'package:staika_app/domain/repositories/login_repo.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/social_login.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

class LoginUseCase{
  final LoginRepository repository = LoginRepositoryImpl();
  late NetworkDataHelper _networkDataHelper;

  void setNetworkDataHelper(NetworkDataHelper networkDataHelper) {
    _networkDataHelper = networkDataHelper;
  }
  Future<bool> login(SocialType type ,LocalSaveUseCase localSaveUseCase) async{
    final String token = await SocialLoginFactory().getSocialObject(type).getToken();
    final Completer<bool> completer = Completer();

    if(token.isNotEmpty) {
      String? fcmToken = await localSaveUseCase.loadData(key: PrefKey.fcmToken);
      printLongString('id = $token');

      if (type == SocialType.TEST) {
        localSaveUseCase.saveData(key: PrefKey.accessToken, value: SocialType.TEST.accessToken);
        localSaveUseCase.saveData(key: PrefKey.refreshToken, value: SocialType.TEST.refreshToken);
        completer.complete(true);
        return completer.future;
      }

      final SignInSocialModel signInSocialModel = SignInSocialModel(fcmToken: fcmToken ??= '', provider: type.value, token: token, deviceId: 'deviceId');
      _networkDataHelper.execute<TokenEntity>((cancelToken) => repository.sendToken(signInSocialModel), (data){
        localSaveUseCase.saveData(key: PrefKey.accessToken, value: data.accessToken);
        localSaveUseCase.saveData(key: PrefKey.refreshToken, value: data.refreshToken);
        completer.complete(true);
      },error: (p0) {
        print('error = $p0');
      },);
    }else{
      completer.complete(false);
    }
    return completer.future;
  }


  void printLongString(String text) {
    final RegExp pattern = RegExp('.{1,800}'); // 800 is the size of each chunk
    pattern.allMatches(text).forEach((RegExpMatch match) =>   print(match.group(0)));
  }
}
