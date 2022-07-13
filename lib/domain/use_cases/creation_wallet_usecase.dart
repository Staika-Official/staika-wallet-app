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

  Future<bool> createWallet() {
    final LocalSaveUseCase useCase = LocalSaveUseCase();
    final Completer<bool> completer = Completer();
    helper.execute<WalletEntity>((cancelToken) => _createWalletRepository.createWallet(), (wallet) async {
      useCase.savePublicKey(value: wallet.publicKey);

      String? email = await useCase.loadEmail();
      String? password = await useCase.loadPassword();
      if (email != null && password != null) {
        String encryptedKey = _verificationPrivateKeyUseCase.encrypt(wallet.secretKey, email, password);
        useCase.saveSecretKey(value: encryptedKey);

        helper.execute(
          (cancelToken) {
            final WalletSecretKeyModel model = WalletSecretKeyModel(secretKey: encryptedKey);
            return _postWalletSecretKeyRepository.postWalletSecretKey(wallet.publicKey, model);
          },
          (value) {
            completer.complete(true);
          },
          error: (p0) => print("error = $p0"),
        );
      } else {
        completer.complete(false);
      }
    });
    return completer.future;
  }
}
