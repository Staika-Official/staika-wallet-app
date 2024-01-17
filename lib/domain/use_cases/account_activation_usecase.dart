import 'dart:async';

import 'package:staika_app/data/repositories/account_activation_repo_impl.dart';
import 'package:staika_app/data/repositories/member_repo_impl.dart';
import 'package:staika_app/data/repositories/uaa_repo_impl.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/member_user_entity.dart';
import 'package:staika_app/domain/entity/uaa_user_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/repositories/login_repo.dart';
import 'package:staika_app/domain/repositories/member_repo.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

class AccountActivationUseCase extends BaseUseCase {
  final AccountActivationRepository _accountActivationRepository = AccountActivationRepositoryImpl();
  final WalletRepository _walletRepository = WalletRepositoryImpl();
  final UaaAccountRepoImpl _uaaAccountRepoImpl = UaaAccountRepoImpl();
  final MemberRepository _memberRepository = MemberRepositoryImpl();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  Future<bool> activationAccount() async {
    final Completer<bool> completer = Completer();
    final String? userId = await _localSaveUseCase.loadUaaId();

    getNetWorkHelper().syncExecute4<void, WalletEntity, UserEntity, MemberUserEntity>(
      (ct) => _accountActivationRepository.activationAccount(ct, userId!),
      (ct, voidResult) => _walletRepository.getWallet(ct, userId!),
      (ct, voidResult, WalletEntity wallet) => _uaaAccountRepoImpl.getUaaAccount(ct),
      (ct, voidResult, WalletEntity wallet, UserEntity user) => _memberRepository.getMemberInfo(ct, user.id.toString()),
      (voidResult, WalletEntity model, UserEntity user, MemberUserEntity member) async {
        await _localSaveUseCase.saveSecretKey(value: model.secretKey);
        await _localSaveUseCase.savePublicKey(value: model.publicKey);

        await _localSaveUseCase.saveUaaID(id: user.id.toString());
        await _localSaveUseCase.saveNickname(nickname: member.nickname);
        await _localSaveUseCase.saveProfileImage(profileImageUrl: member.profileImageUrl);
        await _localSaveUseCase.saveEmail(email: user.email);
        await _localSaveUseCase.saveIsCertified(authorities: user.authorities);
        await _localSaveUseCase.saveProviders(providers: member.provider);

        completer.complete(true);
      },
      errorCallback: (err) {
        completer.complete(false);
      },
    );

    return completer.future;
  }
}
