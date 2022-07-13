import 'dart:async';

import 'package:staika_app/data/models/wallet_secretkey_moel.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/wallet_entitiy.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/verification_private_key_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/11
/// Time: 1:40 오후
class CreationWalletUseCase extends BaseUseCase{
  final CreateWalletRepository _createWalletRepository = CreateWalletRepositoryImpl();
  final PostWalletSecretKeyRepository _postWalletSecretKeyRepository = PostWalletSecretKeyRepositoryImpl();
  final VerificationPrivateKeyUseCase _verificationPrivateKeyUseCase = VerificationPrivateKeyUseCase();

  Future<bool> createWallet() {
    final LocalSaveUseCase useCase = LocalSaveUseCase();
    final Completer<bool> completer = Completer();

    helper.syncExecute2<WalletEntity, void>(
          (cancelToken) => _createWalletRepository.createWallet(),
          (cancelToken, itemA) async{
            useCase.savePublicKey(value: itemA.publicKey);

            String? email = await useCase.loadEmail();
            String? password = await useCase.loadPassword();

            if(email != null && password != null){
              String encryptedKey = _verificationPrivateKeyUseCase.encrypt(itemA.secretKey, email, password);
              useCase.saveSecretKey(value: encryptedKey);

              final WalletSecretKeyModel model = WalletSecretKeyModel(secretKey: encryptedKey);
              return _postWalletSecretKeyRepository.postWalletSecretKey(itemA.publicKey, model);
            }
            else{
              completer.complete(false);
            }
          },
          (itemA, itemB) => completer.complete(true));
    return completer.future;
  }
}