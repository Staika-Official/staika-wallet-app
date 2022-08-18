import 'dart:async';

import 'package:staika_app/data/repositories/account_activation_repo_impl.dart';
import 'package:staika_app/data/repositories/member_repo_impl.dart';
import 'package:staika_app/data/repositories/uaa_repo_impl.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/uaa_user_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/repositories/login_repo.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

class AccountActivationUseCase extends BaseUseCase {
  final AccountActivationRepository accountActivationRepository =
      AccountActivationRepositoryImpl();
  final GetWalletSecretKeyRepository getWalletSecretKeyRepository =
      GetWalletSecretKeyRepositoryImpl();
  final UaaAccountRepoImpl uaaAccountRepoImpl = UaaAccountRepoImpl();
  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();

  Future<bool> activationAccount() {
    final Completer<bool> completer = Completer();

    getNetWorkHelper().syncExecute3<void, WalletEntity, UserEntity>(
        (ct) => accountActivationRepository.activationAccount(ct),
        (ct, voidResult) => getWalletSecretKeyRepository.getWalletSecretKey(ct),
        (ct, voidResult, WalletEntity wallet) =>
            uaaAccountRepoImpl.getUaaAccount(ct),
        (voidResult, WalletEntity model, UserEntity user) {
      localSaveUseCase.saveSecretKey(value: model.secretKey);
      localSaveUseCase.savePublicKey(value: model.publicKey);

      localSaveUseCase.saveUaaID(id: user.id.toString());
      localSaveUseCase.saveNickname(nickname: user.nickname);
      localSaveUseCase.saveProfileImage(profileImageUrl: user.profileImageUrl);
      localSaveUseCase.saveEmail(email: user.email);
      localSaveUseCase.saveIsCertified(authorities: user.authorities);
      localSaveUseCase.saveProviders(providers: user.provider);

      completer.complete(true);
    }, error: (err) {
      completer.complete(false);
    });

    return completer.future;
  }
}
