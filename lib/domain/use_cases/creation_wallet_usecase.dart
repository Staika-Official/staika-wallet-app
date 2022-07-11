import 'dart:async';

import 'package:staika_app/data/models/wallet_secretkey_moel.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/wallet_entitiy.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/11
/// Time: 1:40 오후
class CreationWalletUseCase extends BaseUseCase{
  final CreateWalletRepository _createWalletRepository = CreateWalletRepositoryImpl();
  final PostWalletSecretKeyRepository _postWalletSecretKeyRepository = PostWalletSecretKeyRepositoryImpl();


  Future<bool> createWallet(){
    final LocalSaveUseCase useCase = LocalSaveUseCase();
    final Completer<bool> completer = Completer();
    helper.execute<WalletEntity>((cancelToken) => _createWalletRepository.createWallet(), (wallet) {
      useCase.savePublicKey(value: wallet.publicKey);
      useCase.saveSecretKey(value: wallet.secretKey);

      //fixme: 시크릿키 암호화 필요
      helper.execute((cancelToken) {
        final WalletSecretKeyModel model = WalletSecretKeyModel(secretKey: wallet.secretKey);
        return _postWalletSecretKeyRepository.postWalletSecretKey(wallet.publicKey, model);
      } , (value) {
        completer.complete(true);
      },error: (p0) => print("error = $p0"),);

    });
    return completer.future;
  }
}