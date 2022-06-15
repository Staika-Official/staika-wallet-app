import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kakao_flutter_sdk/kakao_flutter_sdk.dart';
import 'package:staika_app/core/constants/social_type.dart';
import 'package:staika_app/data/repositories/login_repo_impl.dart';
import 'package:staika_app/domain/repositories/login_repo.dart';

abstract class LoginUseCase{
  Future<bool> login(SocialType socialType);
}

class LoginUseCaseImpl extends LoginUseCase{
  final LoginRepository repository = LoginRepositoryImpl();

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: <String>[
      'email',
      'https://www.googleapis.com/auth/contacts.readonly',
    ],
  );
  GoogleSignInAccount? _currentUser;

  @override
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
  }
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
