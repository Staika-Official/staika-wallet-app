import 'dart:async';

import 'package:staika_app/data/repositories/account_activation_repo_impl.dart';
import 'package:staika_app/data/repositories/uaa_repo_impl.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/uaa_user_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/repositories/login_repo.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

class AccountActivationUseCase extends BaseUseCase {
  final AccountActivationRepository _accountActivationRepository = AccountActivationRepositoryImpl();
  final WalletRepository _walletRepository = WalletRepositoryImpl();
  final UaaAccountRepoImpl _uaaAccountRepoImpl = UaaAccountRepoImpl();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  Future<bool> activationAccount() async {
    final Completer<bool> completer = Completer();
    final String? userId = await _localSaveUseCase.loadUaaId();

    getNetWorkHelper().syncExecute3<void, WalletEntity, UserEntity>(
      (ct) => _accountActivationRepository.activationAccount(ct, userId!),
      (ct, voidResult) => _walletRepository.getWallet(ct, userId!),
      (ct, voidResult, WalletEntity wallet) => _uaaAccountRepoImpl.getUaaAccount(ct),
      (voidResult, WalletEntity model, UserEntity user) async {
        await _localSaveUseCase.saveSecretKey(value: model.secretKey);
        await _localSaveUseCase.savePublicKey(value: model.publicKey);

        await _localSaveUseCase.saveUaaID(id: user.id.toString());
        await _localSaveUseCase.saveNickname(nickname: user.nickname);
        await _localSaveUseCase.saveProfileImage(profileImageUrl: user.profileImageUrl);
        await _localSaveUseCase.saveEmail(email: user.email);
        await _localSaveUseCase.saveIsCertified(authorities: user.authorities);
        await _localSaveUseCase.saveProviders(providers: user.provider);

        completer.complete(true);
      },
      errorCallback: (err) {
        completer.complete(false);
      },
    );

    return completer.future;
  }
}
