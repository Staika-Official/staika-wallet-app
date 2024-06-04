import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/response_status.dart';
import 'package:staika_app/data/models/sign_in_social_model.dart';
import 'package:staika_app/data/models/terms_history_item_model.dart';
import 'package:staika_app/data/repositories/login_repo_impl.dart';
import 'package:staika_app/data/repositories/member_repo_impl.dart';
import 'package:staika_app/data/repositories/term_repo_impl.dart';
import 'package:staika_app/data/repositories/uaa_repo_impl.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/member_user_entity.dart';
import 'package:staika_app/domain/entity/token_entity.dart';
import 'package:staika_app/domain/entity/uaa_user_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/repositories/login_repo.dart';
import 'package:staika_app/domain/repositories/member_repo.dart';
import 'package:staika_app/domain/repositories/term_repo.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/social_login.dart';

class LoginAndOutUseCase extends BaseUseCase {
  final LoginRepository repository = LoginRepositoryImpl();
  final UaaAccountRepoImpl _uaaAccountRepo = UaaAccountRepoImpl();
  final MemberRepository _memberRepository = MemberRepositoryImpl();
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
        getNetWorkHelper().syncExecute2<UserEntity, MemberUserEntity>(
            (cancelToken) => _uaaAccountRepo.getUaaAccount(cancelToken), (ct, user) => _memberRepository.getMemberInfo(ct, user.id.toString()), (user, member) async {
          await localSaveUseCase.saveUaaID(id: user.id.toString());
          await localSaveUseCase.saveNickname(nickname: member.nickname.toString());
          await localSaveUseCase.saveProfileImage(profileImageUrl: member.profileImageUrl);
          await localSaveUseCase.saveEmail(email: user.email.toString());
          completer.complete(LoginStatus.created);
        });

        return completer.future;
      }

      PackageInfo info = await PackageInfo.fromPlatform();
      String deviceId = await localSaveUseCase.loadUuid() ?? '';
      LoginStatus loginStatus = LoginStatus.failed;

      AndroidDeviceInfo? androidDeviceInfo;
      IosDeviceInfo? iosDeviceInfo;

      Future<void> getDeviceInfo() async {
        final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

        if (Platform.isAndroid) {
          androidDeviceInfo = await deviceInfo.androidInfo;
        } else {
          iosDeviceInfo = await deviceInfo.iosInfo;
        }
      }

      await getDeviceInfo();

      final SignInSocialModel signInSocialModel = SignInSocialModel(
        fcmToken: fcmToken,
        provider: type.name,
        token: token,
        deviceId: deviceId,
        appVersion: info.version,
        platform: Platform.isAndroid ? 'Android' : 'iOS',
        deviceModel: Platform.isAndroid ? androidDeviceInfo!.model : iosDeviceInfo!.utsname.machine,
        osVersion: Platform.isAndroid ? androidDeviceInfo!.version.sdkInt.toString() : iosDeviceInfo!.systemVersion,
        forceLogin: forceLogin,
      );

      getNetWorkHelper().syncExecute4<TokenEntity, UserEntity?, bool, MemberUserEntity?>((ct) => repository.sendToken(ct, signInSocialModel), (ct, tokenEntity) async {
        await localSaveUseCase.saveAccessToken(accessToken: tokenEntity.accessToken);
        await localSaveUseCase.saveRefreshToken(refreshToken: tokenEntity.refreshToken);

        final String status = tokenEntity.accountStatus;

        if (status == 'NORMAL') {
          loginStatus = LoginStatus.success;
          UserEntity? user = await _uaaAccountRepo.getUaaAccount(ct);
          return user;
        } else if (status.startsWith('TERMINATION')) {
          if (status.endsWith('REQUESTED')) {
            await _uaaAccountRepo.getUaaAccount(ct).then((userEntity) async {
              await localSaveUseCase.saveUaaID(id: userEntity.id.toString());
            });
            loginStatus = LoginStatus.terminationRequested; // 탈퇴 요청 후, 14일 이내'
          } else {
            loginStatus = LoginStatus.terminationCompleted; // 탈퇴 요청 후, 15일 이후
          }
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
      }, (ct, tokenEntity, userEntity, agreedToTerms) async {
        if (userEntity != null) {
          return await _memberRepository.getMemberInfo(ct, userEntity.id.toString());
        } else {
          return null;
        }
      }, (tokenEntity, userEntity, agreedToTerms, memberEntity) async {
        // 아이디, 이메일, 프로바이더, 인증여부 저장
        if (userEntity != null && memberEntity != null) {
          await localSaveUseCase.saveUaaID(id: userEntity.id.toString());
          await localSaveUseCase.saveNickname(nickname: memberEntity.nickname);
          await localSaveUseCase.saveProfileImage(profileImageUrl: memberEntity.profileImageUrl);
          await localSaveUseCase.saveEmail(email: userEntity.email);
          await localSaveUseCase.saveProviders(providers: memberEntity.provider);
        }

        // 기가입자
        if (tokenEntity.statusCode == ResponseStatus.success) {
          if (userEntity != null) {
            if (!agreedToTerms) {
              loginStatus = LoginStatus.termsNotAgreed;
            } else {
              loginStatus = await getWalletStatus(localSaveUseCase, userEntity);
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

  Future<LoginStatus> getWalletStatus(LocalSaveUseCase localSaveUseCase, UserEntity userEntity) {
    Completer<LoginStatus> completer = Completer();
    LoginStatus status = LoginStatus.success;
    getNetWorkHelper().execute<WalletEntity>((ct) async => await _walletRepository.getWallet(ct, userEntity.id.toString()), (WalletEntity model) async {
      await localSaveUseCase.savePublicKey(value: model.publicKey);
      await localSaveUseCase.saveSecretKey(value: model.secretKey);

      if (model.verified) {
        status = LoginStatus.success;
      } else {
        status = LoginStatus.walletNeedToBeVerified;
      }
      completer.complete(status);
    }, errorCallback: (error) {
      if (error['errorCode'] == 'NOT_FOUND_WALLET') {
        status = LoginStatus.successButNoWallet;
      } else {
        status = LoginStatus.success;
      }

      completer.complete(status);
    });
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
