import 'dart:async';

import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kakao_flutter_sdk/kakao_flutter_sdk.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:staika_app/core/constants/enums.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/06
/// Time: 10:47 오전
abstract class SocialLogin {
  Future<String> getToken();
}

class SocialLoginFactory {
  SocialLogin getSocialObject(SocialType type) {
    switch (type) {
      case SocialType.EMPTY:
      case SocialType.TEST:
        return TestLogin();
      case SocialType.KAKAO:
        return KakaoLogin();
      case SocialType.GOOGLE:
        return GoogleLogin();
      case SocialType.APPLE:
        return AppleLogin();
    }
  }
}

class GoogleLogin implements SocialLogin {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: <String>[
      'email',
      'https://www.googleapis.com/auth/contacts.readonly',
    ],
  );
  GoogleSignInAccount? _currentUser;

  @override
  Future<String> getToken() async {
    _currentUser ??= await _googleSignIn.signIn();

    GoogleSignInAuthentication? authentication = await _currentUser?.authentication;
    String? idToken = authentication?.idToken;
    return idToken ??= '';
  }
}

class KakaoLogin implements SocialLogin {
  @override
  Future<String> getToken() async {
    Completer<String> completer = Completer();
    if(await isKakaoTalkInstalled()){
      UserApi.instance.loginWithKakaoTalk().then((value){
        completer.complete(value.accessToken);
      }, onError: (err){
        if (err is PlatformException) {
          if(err.code != 'CANCELED'){
            UserApi.instance.loginWithKakaoAccount().then((value) {
              completer.complete(value.accessToken);
            }, onError: (err){
              if (err is PlatformException) {
                completer.completeError(err.message ?? 'PlatformException ${err.code}');
              }else{
                completer.completeError(err.toString());
              }
            });
          }else{
            completer.completeError(err.message ?? 'PlatformException ${err.code}');
          }
        }else{
          completer.completeError(err.toString());
        }
      });
    }else{
      UserApi.instance.loginWithKakaoAccount().then((value) {
        completer.complete(value.accessToken);
      }, onError: (err){
        if (err is PlatformException) {
          completer.completeError(err.message ?? 'PlatformException ${err.code}');
        }else{
          completer.completeError(err.toString());
        }
      });
    }
    return completer.future;
  }
}

class TestLogin implements SocialLogin {
  @override
  Future<String> getToken() {
    return Future.value('test');
  }
}

class AppleLogin implements SocialLogin {
  @override
  Future<String> getToken() async {
    final appleCredential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
    );
    return appleCredential.authorizationCode;
  }
}
