import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/flavors.dart';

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
      case SocialType.empty:
      case SocialType.test:
        return TestLoginAndOut();
      case SocialType.google:
        return GoogleLoginAndOut();
      case SocialType.apple:
        return AppleLoginAndOut();
    }
  }
}

class GoogleLoginAndOut implements SocialLoginAndOut {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: <String>[
      'email',
    ],
  );
  GoogleSignInAccount? _currentUser;

  @override
  Future<String> getToken() async {
    _currentUser ??= await _googleSignIn.signIn();

    GoogleSignInAuthentication? authentication = await _currentUser?.authentication;

    if (authentication == null) return '';

    final credential = GoogleAuthProvider.credential(
      accessToken: authentication.accessToken,
      idToken: authentication.idToken,
    );

    await FirebaseAuth.instance.signInWithCredential(credential);

    String? idToken = authentication.idToken;
    return idToken ??= '';
  }

  @override
  logout() async {
    if (await _googleSignIn.isSignedIn()) {
      await _googleSignIn.signOut();
    }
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
    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        webAuthenticationOptions: WebAuthenticationOptions(
          clientId: F.isDev ? 'io.staika.stage' : 'io.staika',
          redirectUri: Uri.parse(
            F.isDev ? 'https://api.stage.staika.io/services/uaa/api/callbacks/WALLET/sign-in/apple' : 'https://api.staika.io/services/uaa/api/callbacks/WALLET/sign-in/apple',
          ),
        ),
      );

      final credential = OAuthProvider("apple.com").credential(
        accessToken: appleCredential.authorizationCode,
        idToken: appleCredential.identityToken,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);
      return credential.accessToken!;
    } catch (e) {
      print(e);
      return '';
    }
  }

  @override
  logout() {
    FirebaseAuth.instance.signOut();
    return Future.value();
  }
}
