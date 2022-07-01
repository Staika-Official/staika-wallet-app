import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:kakao_flutter_sdk/kakao_flutter_sdk.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:staika_app/core/constants/social_type.dart';
import 'package:staika_app/data/repositories/login_repo_impl.dart';
import 'package:staika_app/domain/repositories/login_repo.dart';

abstract class SocialLogin {
  Future<String> getToken();
}

class GoogleLogin implements SocialLogin{
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: <String>[
      'email',
      'https://www.googleapis.com/auth/contacts.readonly',
    ],
  );
  GoogleSignInAccount? _currentUser;
  @override
  Future<String> getToken() async{
    _currentUser ??= await _googleSignIn.signIn();
    GoogleSignInAuthentication? authentication = await _currentUser?.authentication;
    String? idToken = authentication?.idToken;
    return idToken ??= '';
  }
}

class KakaoLogin implements SocialLogin {
  @override
  Future<String> getToken() async{
    OAuthToken? token;
    try {
      token = await UserApi.instance.loginWithKakaoTalk();
    }catch(e){
      try {
        token = await UserApi.instance.loginWithKakaoAccount();
      } catch(e){
        print('Kakao Login Failed');
      }
    }

    if(token != null){
      return token.accessToken;
    }
    return '';
  }
}
class TestLogin implements SocialLogin{
  @override
  Future<String> getToken() {
    return Future.value('test');
  }

}

class AppleLogin implements SocialLogin {
  @override
  Future<String> getToken() async{
    UserCredential userCredential = await _signInWithApple();

    return userCredential.toString();
  }
  Future<UserCredential> _signInWithApple() async {
    final appleCredential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
    );

    final oauthCredential = OAuthProvider("apple.com").credential(
      idToken: appleCredential.identityToken,
      accessToken: appleCredential.authorizationCode,
    );

    return await FirebaseAuth.instance.signInWithCredential(oauthCredential);
  }
}

class LoginUseCase{
  final LoginRepository repository = LoginRepositoryImpl();

  Future<bool> login(SocialType type) async{
    SocialLogin? socialLogin;
    switch (type) {
      case SocialType.TEST:
        socialLogin = TestLogin();
        break;
      case SocialType.KAKAO:
        socialLogin = KakaoLogin();
        break;
      case SocialType.GOOGLE:
        socialLogin = GoogleLogin();
        break;
      case SocialType.APPLE:
        socialLogin = AppleLogin();
        break;
      default:
    }

    String? token = await socialLogin?.getToken();
    log('token : $token');
    if(token != null && token != '') {
      await repository.sendToken(token, 'GOOGLE');
    }else{
      return false;
    }
    return true;
  }


  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: <String>[
      'email',
      'https://www.googleapis.com/auth/contacts.readonly',
    ],
  );
  GoogleSignInAccount? _currentUser;

  /*@override
  Future<bool> login(SocialType socialType) async {
    switch(socialType){
      case SocialType.KAKAO:
        OAuthToken? token = await _loginWithKakao();
        String? accessToken = token?.accessToken;
        return token != null;
      case SocialType.GOOGLE:
        _currentUser ??= await _googleSignIn.signIn();
        GoogleSignInAuthentication? authentication = await _currentUser?.authentication;
        String? idToken = authentication?.idToken;
        return authentication != null;
      case SocialType.APPLE:
        await _googleSignIn.disconnect();
        _currentUser = null;
        return true;
    }
  }*/
  Future<OAuthToken?> _loginWithKakao() async {
    OAuthToken? token;
    try {
      token = await UserApi.instance.loginWithKakaoTalk();
    }catch(e){
      try {
        token = await UserApi.instance.loginWithKakaoAccount();
      } catch(e){
        print('Kakao Login Failed');
      }
    }
    return token;
  }
}
