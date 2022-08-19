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
abstract class SocialLoginAndOut {
  Future<String> getToken();
  logout();
}

class SocialLoginAndOutFactory {
  SocialLoginAndOut getSocialObject(SocialType type) {
    switch (type) {
      case SocialType.EMPTY:
      case SocialType.TEST:
        return TestLoginAndOut();
      case SocialType.KAKAO:
        return KakaoLoginAndOut();
      case SocialType.GOOGLE:
        return GoogleLoginAndOut();
      case SocialType.APPLE:
        return AppleLoginAndOut();
    }
  }
}

class GoogleLoginAndOut implements SocialLoginAndOut {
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

  @override
  logout() async{
    if(await _googleSignIn.isSignedIn()){
      await _googleSignIn.signOut();
    }
  }
}

class KakaoLoginAndOut implements SocialLoginAndOut {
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
  @override
  logout() async{
    await UserApi.instance.logout();
  }
}

class TestLoginAndOut implements SocialLoginAndOut {
  @override
  Future<String> getToken() {
    return Future.value('test');
  }
  @override
  logout() {
    return Future.value();
  }
}

class AppleLoginAndOut implements SocialLoginAndOut {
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
  @override
  logout() {
    return Future.value();
  }
}