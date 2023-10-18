import 'dart:async';

import 'package:staika_app/data/models/wallet_secretkey_model.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/verification_private_key_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/11
/// Time: 1:40 오후
class CreationWalletUseCase extends BaseUseCase {
  final CreateWalletRepository _createWalletRepository = CreateWalletRepositoryImpl();
  final PostWalletSecretKeyRepository _postWalletSecretKeyRepository = PostWalletSecretKeyRepositoryImpl();
  final VerificationPrivateKeyUseCase _verificationPrivateKeyUseCase = VerificationPrivateKeyUseCase();

  Future<bool> createWallet() async {
    final LocalSaveUseCase useCase = LocalSaveUseCase();
    final Completer<bool> completer = Completer();
    String? userId = await LocalSaveUseCase().loadUaaId();

    getNetWorkHelper().syncExecute2<WalletEntity, void>((cancelToken) => _createWalletRepository.createWallet(cancelToken, userId!), (cancelToken, itemA) async {
      useCase.savePublicKey(value: itemA.publicKey);

      final String? email = await useCase.loadEmail();
      final String? password = await useCase.loadPassword();

      if (email != null && password != null) {
        String encryptedKey = _verificationPrivateKeyUseCase.encrypt(itemA.secretKey, email, password);
        useCase.saveSecretKey(value: encryptedKey);

        final WalletSecretKeyModel model = WalletSecretKeyModel(publicKey: itemA.publicKey, secretKey: encryptedKey);
        return _postWalletSecretKeyRepository.postWalletSecretKey(cancelToken, model);
      } else {
        completer.complete(false);
      }
    }, (itemA, itemB) => completer.complete(true));
    return completer.future;
  }
}
