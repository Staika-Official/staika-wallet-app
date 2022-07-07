import 'package:firebase_auth/firebase_auth.dart';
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
    OAuthToken? token;
    try {
      token = await UserApi.instance.loginWithKakaoTalk();
    } catch (e) {
      try {
        token = await UserApi.instance.loginWithKakaoAccount();
      } catch (e) {
        print('Kakao Login Failed');
      }
    }
    if (token != null) {
      return token.accessToken;
    }
    return '';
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
