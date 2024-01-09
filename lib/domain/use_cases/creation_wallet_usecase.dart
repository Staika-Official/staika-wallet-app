import 'dart:async';

import 'package:solana_web3/solana_web3.dart';
import 'package:staika_app/data/models/wallet_key_pair_model.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

import 'verification_private_key_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/11
/// Time: 1:40 오후
class CreationWalletUseCase extends BaseUseCase {
  final WalletRepository _createWalletRepository = WalletRepositoryImpl();
  final VerificationPrivateKeyUseCase _verificationPrivateKeyUseCase = VerificationPrivateKeyUseCase();

  Future<bool> createWallet() async {
    final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();
    final Completer<bool> completer = Completer();

    final wallet = Keypair.generateSync();
    final String? email = await _localSaveUseCase.loadEmail();
    final String? password = await _localSaveUseCase.loadPassword();
    final String? userId = await _localSaveUseCase.loadUaaId();

    String publicKey = wallet.publicKey.toBase58();
    // 암호화된 시크릿키
    String encryptSecretKey = _verificationPrivateKeyUseCase.encrypt(base58.encode(wallet.secretKey), email!, password!);

    WalletKeyPairModel keyPairModel = WalletKeyPairModel(
      publicKey: publicKey,
      secretKey: encryptSecretKey,
    );

    getNetWorkHelper().syncExecute2<WalletEntity, void>(
      (cancelToken) => _createWalletRepository.createWallet(cancelToken, userId!, keyPairModel),
      (cancelToken, itemA) async {
        await _localSaveUseCase.savePublicKey(value: itemA.publicKey);
        await _localSaveUseCase.saveSecretKey(value: itemA.secretKey);
      },
      (itemA, itemB) => completer.complete(true),
    );
    return completer.future;
  }
}
