import 'dart:async';

import 'package:staika_app/data/repositories/account_activation_repo_impl.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/repositories/login_repo.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

class AccountActivationUseCase extends BaseUseCase{
  final AccountActivationRepository accountActivationRepository = AccountActivationRepositoryImpl();
  final GetWalletSecretKeyRepository getWalletSecretKeyRepository = GetWalletSecretKeyRepositoryImpl();
  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();

  Future<bool> activationAccount(){
    final Completer<bool> completer = Completer();

    helper.syncExecute2<void, WalletEntity>(
            (ct) => accountActivationRepository.activationAccount(ct),
            (ct, voidResult) => getWalletSecretKeyRepository.getWalletSecretKey(ct),
            (voidResult, WalletEntity model) {
              localSaveUseCase.saveSecretKey(value: model.secretKey);
              localSaveUseCase.savePublicKey(value: model.publicKey);

              completer.complete(true);
            }, error: (err) {
              completer.complete(false);
            });

    return completer.future;
  }
}