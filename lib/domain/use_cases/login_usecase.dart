import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kakao_flutter_sdk/kakao_flutter_sdk.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:staika_app/core/constants/social_type.dart';
import 'package:staika_app/data/models/sign_in_social_model.dart';
import 'package:staika_app/data/repositories/login_repo_impl.dart';
import 'package:staika_app/data/repositories/shared_pref.dart';
import 'package:staika_app/domain/entity/token_entity.dart';
import 'package:staika_app/domain/repositories/login_repo.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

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
  late NetworkDataHelper _networkDataHelper;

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
    Completer<bool> completer = Completer();

    if(token != null && token != '') {
      String? fcmToken = await SharedPref.getInstance().loadData(PrefKey.fcmToken);
      SignInSocialModel signInSocialModel = SignInSocialModel(fcmToken: fcmToken ??= '', provider: type.value, token: token, deviceId: 'deviceId');
      _networkDataHelper.execute<TokenEntity>((cancelToken) => repository.sendToken(signInSocialModel), (data){
        SharedPref.getInstance().saveData(PrefKey.accessToken, data.accessToken);
        SharedPref.getInstance().saveData(PrefKey.refreshToken, data.refreshToken);
        completer.complete(true);
      });
    }else{
      completer.complete(false);
    }

    return completer.future;
  }

  setNetworkDataHelper(NetworkDataHelper networkDataHelper) {
     _networkDataHelper = networkDataHelper;
  }
}
