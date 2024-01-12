import 'dart:async';
import 'dart:convert';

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
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  Future<bool> createWallet() async {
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
      isOverLapCheck: false,
      errorCallback: (error) {
        print(error);
        completer.completeError(error['errorMessage']);
      },
    );
    return completer.future;
  }

  Future<bool> encryptionIsValid() async {
    final Completer<bool> completer = Completer();
    final VerificationPrivateKeyUseCase _verificationPrivateKeyUseCase = VerificationPrivateKeyUseCase();

    final String? email = await _localSaveUseCase.loadEmail();
    final String? password = await _localSaveUseCase.loadPassword();
    // final String? email = 'zicnet004@gmail.com';
    // final String? password = '!!qhd0328';
    final String? userId = await _localSaveUseCase.loadUaaId();

    getNetWorkHelper().execute<WalletEntity>(
      (cancelToken) => _createWalletRepository.getWallet(cancelToken, userId!),
      (walletEntity) async {
        String decrypted = _verificationPrivateKeyUseCase.decrypt(walletEntity.secretKey, email!, password!) ?? '';
        // String decrypted = _verificationPrivateKeyUseCase.decrypt(
        //         'LTYYb5Fl7tzSW+8td1FUDdd2VVhD6ZuSY8N1YEWQcRL/e/Kq+zL2Fs9uZ4LEAqsF2pa+RyCXB6GJRpoDHnzhoxrwg9IaUS7AQ2MHAz1p4mrUY0dbd67RaRx9kCMyj8KE', email!, password!) ??
        //     '';
        if (decrypted != '') {
          try {
            const Utf8Decoder(allowMalformed: false).convert(decrypted.codeUnits);
            completer.complete(true);
          } catch (e) {
            print(e);
            completer.complete(false);
          }
        } else {
          completer.complete(false);
        }
      },
      isOverLapCheck: false,
      errorCallback: (error) => completer.completeError(error['errorMessage']),
    );

    return completer.future;
  }

  Future<void> disableWallet() async {
    final Completer<void> completer = Completer();

    final String? userId = await _localSaveUseCase.loadUaaId();

    getNetWorkHelper().execute<void>(
      (ct) => _createWalletRepository.disableWallet(ct, userId!),
      (p0) {
        completer.complete();
      },
      isOverLapCheck: false,
      errorCallback: (error) => completer.completeError(error['errorMessage']),
    );

    return completer.future;
  }
}
