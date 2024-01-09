import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:package_info_plus/package_info_plus.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/response_status.dart';
import 'package:staika_app/data/models/sign_in_social_model.dart';
import 'package:staika_app/data/models/terms_history_item_model.dart';
import 'package:staika_app/data/repositories/login_repo_impl.dart';
import 'package:staika_app/data/repositories/term_repo_impl.dart';
import 'package:staika_app/data/repositories/uaa_repo_impl.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/token_entity.dart';
import 'package:staika_app/domain/entity/uaa_user_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/repositories/login_repo.dart';
import 'package:staika_app/domain/repositories/term_repo.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/social_login.dart';

class LoginAndOutUseCase extends BaseUseCase {
  final LoginRepository repository = LoginRepositoryImpl();
  final UaaAccountRepoImpl _uaaAccountRepo = UaaAccountRepoImpl();
  final WalletRepository _walletRepository = WalletRepositoryImpl();
  final TermPostRepository _termPostRepository = TermPostRepositoryImpl();

  String? _savedToken;

  Future<LoginStatus> login(SocialType type, LocalSaveUseCase localSaveUseCase, bool forceLogin) async {
    String token;
    if (_savedToken != null && forceLogin) {
      token = _savedToken!;
      _savedToken = null;
    } else {
      token = await SocialLoginAndOutFactory().getSocialObject(type).getToken();
      _savedToken = token;
    }
    final Completer<LoginStatus> completer = Completer();

    if (token.isNotEmpty) {
      String fcmToken = await localSaveUseCase.loadFcmToken() ?? '';
      log('id = $token');

      if (type == SocialType.test) {
        await localSaveUseCase.saveAccessToken(accessToken: SocialType.test.accessToken);
        await localSaveUseCase.saveRefreshToken(refreshToken: SocialType.test.refreshToken);
        getNetWorkHelper().execute<UserEntity>((cancelToken) => _uaaAccountRepo.getUaaAccount(cancelToken), (value) async {
          await localSaveUseCase.saveUaaID(id: value.id.toString());
          await localSaveUseCase.saveNickname(nickname: value.nickname.toString());
          await localSaveUseCase.saveProfileImage(profileImageUrl: value.profileImageUrl);
          await localSaveUseCase.saveEmail(email: value.email.toString());
          completer.complete(LoginStatus.created);
        });

        return completer.future;
      }

      PackageInfo info = await PackageInfo.fromPlatform();
      String deviceId = await localSaveUseCase.loadUuid() ?? '';
      LoginStatus loginStatus = LoginStatus.failed;

      final SignInSocialModel signInSocialModel = SignInSocialModel(
        fcmToken: fcmToken,
        provider: type.name,
        token: token,
        deviceId: deviceId,
        appVersion: info.version,
        platform: Platform.isAndroid ? 'Android' : 'iOS',
        forceLogin: forceLogin,
      );

      getNetWorkHelper().syncExecute3<TokenEntity, UserEntity?, bool>((ct) => repository.sendToken(ct, signInSocialModel), (ct, tokenEntity) async {
        await localSaveUseCase.saveAccessToken(accessToken: tokenEntity.accessToken);
        await localSaveUseCase.saveRefreshToken(refreshToken: tokenEntity.refreshToken);

        final String status = tokenEntity.accountStatus;

        if (status == 'NORMAL') {
          loginStatus = LoginStatus.success;
          return _uaaAccountRepo.getUaaAccount(ct);
        } else if (status.startsWith('TERMINATION')) {
          await _uaaAccountRepo.getUaaAccount(ct).then((userEntity) async {
            await localSaveUseCase.saveUaaID(id: userEntity.id.toString());
          });

          loginStatus = status.endsWith('REQUESTED')
                  ? LoginStatus.terminationRequested // 탈퇴 요청 후, 14일 이내
                  : LoginStatus.terminationCompleted // 탈퇴 요청 후, 15일 이후
              ;
        } else if (status == 'ALREADY_CONNECTED_DEVICE') {
          loginStatus = LoginStatus.alreadyConnectedDevice;
        } else {
          loginStatus = LoginStatus.failed;
        }

        return Future(() => null);
      }, (ct, tokenEntity, userEntity) async {
        if (userEntity != null) {
          return await validateTermsAgreement(userEntity.id.toString());
        } else {
          return false;
        }
      }, (tokenEntity, userEntity, agreedToTerms) async {
        // 아이디, 이메일, 프로바이더, 인증여부 저장
        if (userEntity != null) {
          await localSaveUseCase.saveUaaID(id: userEntity.id.toString());
          await localSaveUseCase.saveNickname(nickname: userEntity.nickname);
          await localSaveUseCase.saveProfileImage(profileImageUrl: userEntity.profileImageUrl);
          await localSaveUseCase.saveEmail(email: userEntity.email);
          await localSaveUseCase.saveIsCertified(authorities: userEntity.authorities);
          await localSaveUseCase.saveProviders(providers: userEntity.provider);
        }

        // 기가입자
        if (tokenEntity.statusCode == ResponseStatus.success) {
          if (userEntity != null) {
            if (!agreedToTerms) {
              loginStatus = LoginStatus.termsNotAgreed;
            } else {
              getNetWorkHelper().execute<WalletEntity>((ct) => _walletRepository.getWallet(ct, userEntity.id.toString()), (WalletEntity model) async {
                await localSaveUseCase.saveSecretKey(value: model.secretKey);
                await localSaveUseCase.savePublicKey(value: model.publicKey);

                loginStatus = (LoginStatus.success);
              }, errorCallback: (error) {
                if (error['errorCode'] == 'NOT_FOUND_WALLET') {
                  loginStatus = LoginStatus.successButNotWallet;
                } else {
                  loginStatus = LoginStatus.failed;
                }
              });
            }
          }
        }
        // 최초 생성
        else if (tokenEntity.statusCode == ResponseStatus.created) {
          loginStatus = LoginStatus.created;
        }
        completer.complete(loginStatus);
      }, errorCallback: (err) {
        loginStatus = LoginStatus.failed;
        completer.complete(loginStatus);
      });
    }

    return completer.future;
  }

  Future<bool> validateTermsAgreement(String userId) async {
    Completer<bool> completer = Completer();
    getNetWorkHelper().execute<List<TermsHistoryItemModel>>(
      (ct) => _termPostRepository.getTermsHistory(cancelToken: ct, userId: userId),
      (result) {
        if (result.isNotEmpty &&
            result.singleWhere((term) => term.boardType == 'TERMS', orElse: () => TermsHistoryItemModel(activated: false, boardType: 'TERMS')).activated &&
            result.singleWhere((term) => term.boardType == 'PRIVACY', orElse: () => TermsHistoryItemModel(activated: false, boardType: 'PRIVACY')).activated) {
          completer.complete(true);
          return;
        }
        completer.complete(false);
      },
      errorCallback: (error) {
        completer.complete(false);
      },
    );

    return completer.future;
  }

  Future<bool> logout({SocialType type = SocialType.google}) async {
    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    localSaveUseCase.removeData();
    String? socialTypeStr = await localSaveUseCase.loadSocialType();
    if (socialTypeStr != null && socialTypeStr.isNotEmpty) {
      try {
        final SocialType socialType = SocialType.values.where((element) => element.name == socialTypeStr).first;
        await SocialLoginAndOutFactory().getSocialObject(socialType).logout();
      } catch (e) {
        await SocialLoginAndOutFactory().getSocialObject(SocialType.google).logout();
      }
    } else {
      await SocialLoginAndOutFactory().getSocialObject(type).logout();
    }
    await localSaveUseCase.saveSignInStep(step: SignInStep.init);
    return Future.value(true);
  }
}
