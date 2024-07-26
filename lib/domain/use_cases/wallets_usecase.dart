import 'dart:async';

import 'package:dio/dio.dart';
import 'package:staika_app/data/models/lock_wallet_model.dart';
import 'package:staika_app/data/models/nft_detail_model.dart';
import 'package:staika_app/data/models/nft_model.dart';
import 'package:staika_app/data/models/price_info_model.dart';
import 'package:staika_app/data/models/token_info_model.dart';
import 'package:staika_app/data/models/transaction_info_model.dart';
import 'package:staika_app/data/models/wallet_info_model.dart';
import 'package:staika_app/data/models/wallet_nft_transactions_list_model.dart';
import 'package:staika_app/data/models/wallet_nft_transfer_model.dart';
import 'package:staika_app/data/models/wallet_nft_transfer_response_model.dart';
import 'package:staika_app/data/models/wallet_solana_transfer_model.dart';
import 'package:staika_app/data/models/wallet_solana_transfer_response_model.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/lock_wallet_info_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/common/number_format.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/17
/// Time: 11:53 오전
class WalletsUseCase extends BaseUseCase {
  final RequestTransferRepository _solanaTransfer = RequestTransferRepositoryImpl();
  final GetTokenRepository _tokenInfoRepository = TokenInfoRepositoryImpl();
  final GetTokenPriceInfoRepository _tokenPriceInfoRepository = TokenPriceRepositoryImpl();
  final GetTransactionHistoryRepository _transactionHistoryRepository = WalletTransactionHistoryRepositoryImpl();
  final LockWalletInfoRepository _lock = LockWalletInfoRepositoryImpl();
  final WalletRepository _walletRepository = WalletRepositoryImpl();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();
  final SolanaClientAddressRepository _solanaClientAddressRepository = SolanaClientAddressRepositoryImpl();
  final NftRepository _nftRepository = NftRepositoryImpl();

  Future<List<TokenInfoModel>> _getTokenList(CancelToken token) async {
    final String? userId = await _localSaveUseCase.loadUaaId();
    return _tokenInfoRepository.getTokenList(token, userId!);
  }

  Future<TokenInfoModel> getTokenBySymbol(String symbol) async {
    final Completer<TokenInfoModel> completer = Completer();

    final String? userId = await _localSaveUseCase.loadUaaId();
    getNetWorkHelper().execute<TokenInfoModel>((cancelToken) => _tokenInfoRepository.getTokenBalance(cancelToken, symbol, userId!), (tokenInfo) {
      completer.complete(tokenInfo);
    });

    return completer.future;
  }

  Future<String> _getLocalPublicKey() async {
    final String? publicKey = await _localSaveUseCase.loadPublicKey();
    return publicKey ?? '';
  }

  Future<List<PriceInfoModel>> _getPriceInfoList(CancelToken token) {
    return _tokenPriceInfoRepository.getPriceInfoList(token);
  }

  Future<List<LockWalletItemModel>> getLockWalletModels({Function(String err)? error}) async {
    final Completer<List<LockWalletItemModel>> completer = Completer();
    final String publicKey = await _getLocalPublicKey();
    getNetWorkHelper().execute<List<LockWalletInfoEntity>>((cancelToken) => _lock.getLockWalletInfo(cancelToken, publicKey), (value) {
      final List<LockWalletItemModel> tempList = [];
      for (var e in value) {
        final LockWalletItemModel model = LockWalletItemModel(
          address: e.address,
          transaction: e.transaction,
          amount: e.amount,
          createdDate: e.createdDate,
          tokenAddress: e.tokenAddress,
        );
        tempList.add(model);
      }
      completer.complete(tempList);
    }, errorCallback: (error) {
      completer.completeError(error);
    });

    return completer.future;
  }

  Future<List<WalletInfoModel>?> getWalletModels({Function(Map err)? errorCallback}) async {
    String? requestedDateTime = await _localSaveUseCase.loadRPCRequestTime();
    if (requestedDateTime != null && DateTime.now().isBefore(DateTime.parse(requestedDateTime).add(const Duration(seconds: 10)))) return null;

    await _localSaveUseCase.saveRPCRequestTime(dateTime: DateTime.now().toString());
    Completer<List<WalletInfoModel>?> completer = Completer();
    final String publicKey = await _getLocalPublicKey();
    if (publicKey.isEmpty) {
      final String? userId = await _localSaveUseCase.loadUaaId();
      getNetWorkHelper().execute<WalletEntity>((ct) => _walletRepository.getWallet(ct, userId!), (wallet) async {
        await _localSaveUseCase.savePublicKey(value: wallet.publicKey);
        await _localSaveUseCase.saveSecretKey(value: wallet.secretKey);
        await _localSaveUseCase.removeRPCRequestTime();
        // if (!wallet.verified) {
        //   completer.complete(null);
        // }
        completer.complete(null);
      }, errorCallback: (error) {
        Map<String, dynamic> e = error as Map<String, dynamic>;
        if (errorCallback != null) errorCallback(error);
      });
    } else {
      getNetWorkHelper().syncExecute3<List<TokenInfoModel>, List<TokenInfoModel>, List<PriceInfoModel>>(
        (cancelToken) => _getTokenList(cancelToken),
        (cancelToken, tokenList) async {
          List<TokenInfoModel> lockedUpTokenList = [];

          final List<LockWalletItemModel> list = await getLockWalletModels();
          for (var i = 0; i < list.length; i++) {
            lockedUpTokenList.add(TokenInfoModel(
              logoUrl: 'https://www.arweave.net/Mxb5JuKq8ZKAzWryrxn76e87cKlA89R-HeE0kFCh878?ext=png',
              decimals: 9,
              name: 'Staika Lockup #${i + 1}',
              symbol: 'STIK',
              amount: list[i].amount,
              tokenAddress: list[i].address,
              uiAmountString: NumberFormatUtil.getDecimalNumber(list[i].amount, 9),
            ));
          }

          return lockedUpTokenList;
        },
        (cancelToken, tokenList, lockedUpTokenList) {
          return _getPriceInfoList(cancelToken);
        },
        (tokenList, lockedUpTokenList, priceInfoList) {
          final List<TokenInfoModel> mergedList = List.from(tokenList)..addAll(lockedUpTokenList);

          List<WalletInfoModel> walletList = mergedList.map((token) {
            WalletInfoModel wallet = WalletInfoModel.fromJson(token.toJson());
            wallet.quotes = priceInfoList.singleWhere((priceInfo) => priceInfo.symbol == token.symbol).quotes;
            return wallet;
          }).toList();

          completer.complete(walletList);
        },
        errorCallback: errorCallback,
      );
    }

    return completer.future;
  }

  Future<List<TransactionInfoModel>> getTransactionHistoryList(String symbol, Function(Map err)? errorCallback) async {
    final String? userId = await _localSaveUseCase.loadUaaId();
    final String? wallet = await _localSaveUseCase.loadPublicKey();
    final Completer<List<TransactionInfoModel>> completer = Completer();
    if (wallet == null) {
      completer.completeError(Lang.current.no_wallet);
    }

    getNetWorkHelper().execute<List<TransactionInfoModel>>((cancelToken) => _transactionHistoryRepository.getTransactionHistory(cancelToken, symbol, userId!), (transactionList) {
      final List<TransactionInfoModel> transactionHistoryList = [];
      transactionHistoryList.addAll(transactionList);

      completer.complete(transactionHistoryList);
    }, errorCallback: errorCallback);
    return completer.future;
  }

  Future<WalletSolanaTransferResponseModel> transferSolana({required String symbol, required WalletSolanaTransferModel transferModel}) async {
    final Completer<WalletSolanaTransferResponseModel> completer = Completer();
    final String? userId = await _localSaveUseCase.loadUaaId();
    final String? wallet = await _localSaveUseCase.loadPublicKey();
    if (wallet == null) {
      completer.completeError(Lang.current.no_wallet);
    }
    getNetWorkHelper().execute<WalletSolanaTransferResponseModel>(
        (ct) => _solanaTransfer.requestTransfer(
              ct,
              symbol,
              userId!,
              transferModel,
            ),
        (value) => completer.complete(value), errorCallback: (error) {
      completer.completeError(error['errorMessage']);
    });
    return completer.future;
  }

  Future<String> getProviderUrl() async {
    final Completer<String> completer = Completer();

    getNetWorkHelper().execute<dynamic>(
      (ct) => _solanaClientAddressRepository.getProviderUrl(ct),
      (value) => completer.complete(value),
      errorCallback: (error) {
        completer.completeError(error['errorMessage']);
      },
    );
    return completer.future;
  }

  Future<List<NftModel>> getNftList() async {
    final Completer<List<NftModel>> completer = Completer();
    final String? userId = await _localSaveUseCase.loadUaaId();

    getNetWorkHelper().execute<List<NftModel>>(
      (ct) => _nftRepository.getNftList(ct, userId!),
      (value) {
        completer.complete(value);
      },
      errorCallback: (error) {
        completer.completeError(error['errorMessage'] ?? error['message']);
      },
    );

    return completer.future;
  }

  Future<NftDetailModel> getNftDetail(String mintAddress) async {
    final Completer<NftDetailModel> completer = Completer();

    getNetWorkHelper().execute<NftDetailModel>(
      (ct) => _nftRepository.getNftDetail(ct, mintAddress),
      (value) {
        completer.complete(value);
      },
      errorCallback: (error) {
        completer.completeError(error['errorMessage']);
      },
    );

    return completer.future;
  }

  Future<WalletNftTransferResponseModel> transferNft(WalletNftTransferModel transferModel) async {
    final Completer<WalletNftTransferResponseModel> completer = Completer();
    final String? userId = await _localSaveUseCase.loadUaaId();

    getNetWorkHelper().execute<WalletNftTransferResponseModel>(
      (ct) => _nftRepository.requestNftTransfer(ct, userId!, transferModel),
      (value) {
        completer.complete(value);
      },
      errorCallback: (error) {
        completer.completeError(error['errorMessage'] ?? error['message']);
      },
    );
    return completer.future;
  }

  Future<List<NftTransaction>> getNftTransactionsList(String? cursor) async {
    final Completer<List<NftTransaction>> completer = Completer();
    final String? userId = await _localSaveUseCase.loadUaaId();
    final List<NftTransaction> nftTransactions = List.empty(growable: true);

    try {
      getNetWorkHelper().execute<List<NftTransaction>>(
        (ct) async {
          WalletNftTransactionsListModel listModel = await _nftRepository.getNftTransactionsList(ct, userId!, 10, cursor);
          nftTransactions.addAll(listModel.transactions);

          while (listModel.hasNext) {
            listModel = await _nftRepository.getNftTransactionsList(ct, userId, 30, listModel.cursor);
            nftTransactions.addAll(listModel.transactions);
          }

          return nftTransactions;
        },
        (value) {
          completer.complete(value);
        },
        errorCallback: (error) {
          completer.completeError(error['errorMessage'] ?? error['message']);
        },
      );
    } catch (e) {
      print(e);
    }

    return completer.future;
  }
}
