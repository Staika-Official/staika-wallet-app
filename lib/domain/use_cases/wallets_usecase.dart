import 'dart:async';

import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/models/lock_wallet_model.dart';
import 'package:staika_app/data/models/send_transfer_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/account_info_entity.dart';
import 'package:staika_app/domain/entity/amount_entity.dart';
import 'package:staika_app/domain/entity/lock_wallet_info_entity.dart';
import 'package:staika_app/domain/entity/price_Info_entity.dart';
import 'package:staika_app/domain/entity/token_info_entity.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/entity/wallet_fee_entity.dart';
import 'package:staika_app/domain/entity/wallet_info_entity.dart';
import 'package:staika_app/domain/entity/wallet_transfer_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/common/number_format.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/17
/// Time: 11:53 오전
class WalletsUseCase extends BaseUseCase {
  final WalletAccountInfoRepositoryImpl _account = WalletAccountInfoRepositoryImpl();
  final WalletPriceRepositoryImpl _priceRepo = WalletPriceRepositoryImpl();
  final WalletTransactionRepositoryImpl _transaction = WalletTransactionRepositoryImpl();
  final GetFeeInfoRepositoryImpl _fee = GetFeeInfoRepositoryImpl();
  final PostTransferRepositoryImpl _transfer = PostTransferRepositoryImpl();
  final LockWalletInfoRepositoryImpl _lock = LockWalletInfoRepositoryImpl();

  Future<List<AccountInfoEntity>> _getInfo(CancelToken token) async {
    return _account.getAccountInfo(token, await _getLocalPublicKey());
  }

  Future<String> _getLocalPublicKey() async {
    final LocalSaveUseCase saveUseCase = LocalSaveUseCase();
    final String? publicKey = await saveUseCase.loadPublicKey();
    return publicKey ?? '';
  }

  Future<List<PriceInfoEntity>> _getPriceInfo(CancelToken token, String mint) {
    return _priceRepo.getPriceInfo(token, mint);
  }

  Future<WalletModel> getWalletModels({Function(String err)? error}) async {
    Completer<WalletModel> completer = Completer();
    final hasPublicKey = await _getLocalPublicKey();
    if (hasPublicKey.isEmpty) {
      completer.completeError('지갑 없음 에러');
    }
    //   getNetWorkHelper().syncExecute3<List<AccountInfoEntity>, List<LockWalletInfoEntity>, List<PriceInfoEntity>>((cancelToken) => _getInfo(cancelToken), (cancelToken, item) {
    //
    //     return _getPriceInfo(
    //         cancelToken, item.fold<String>('', (previousValue, element) => element.tokenInfo.publicKey.isNotEmpty ? "$previousValue,${element.tokenInfo.publicKey}" : element.tokenInfo.publicKey));
    //   }, (item, item2, item3) {
    //     final List<WalletItemModel> tempList = item.map<WalletItemModel>((e) {
    //       final localFormat = DateFormat("MM.dd HH:mm");
    //       final List<PriceInfoModel> priceInfo = item2.removeAt(0).priceInfo.map<PriceInfoModel>((e) {
    //         return PriceInfoModel(
    //             price: e.price,
    //             volume24h: e.volume24h,
    //             currency: e.currency,
    //             fullyDilutedMarketCap: e.fullyDilutedMarketCap,
    //             lastUpdated: e.lastUpdated,
    //             marketCap: e.marketCap,
    //             marketCapDominance: e.marketCapDominance,
    //             percentChange1h: e.percentChange1h,
    //             percentChange7d: e.percentChange7d,
    //             percentChange24h: e.percentChange24h,
    //             volumeChange24h: e.volumeChange24h,
    //             isUp: e.percentChange1h >= 0,
    //             priceUI: NumberFormatUtil.getNumberToCommaFromCurrency(e.price, Currency.values.where((element) => element.name.toUpperCase() == e.currency).first),
    //             percentChange1hUI: e.percentChange1h.toStringAsFixed(2),
    //             marketCapDateTimeUI: e.lastUpdated == '' ? '' : localFormat.format(DateTime.parse(e.lastUpdated).toLocal()));
    //       }).toList();
    //       return WalletItemModel(publicKey: e.publicKey, tokenInfo: e.tokenInfo, priceInfo: priceInfo, solBalance: e.balance, balance: e.balance, isNew: false, owner: e.owner, solPriceInfo: priceInfo);
    //     }).toList();
    //
    //     // tempList.forEach((element) {
    //     //   print(element.toJson());
    //     // });
    //
    //     final WalletItemModel walletItemModel = tempList.where((element) => element.tokenInfo.symbol == TokenType.sol.tokenName).last;
    //     final AmountEntity solItem = walletItemModel.balance;
    //     final List<PriceInfoModel> solPriceItem = walletItemModel.priceInfo;
    //
    //     final WalletModel walletModel = WalletModel(
    //         itemList: tempList.map((e) {
    //       if (e.tokenInfo.symbol == TokenType.ezt.tokenName || e.tokenInfo.symbol == TokenType.stik.tokenName) {
    //         e.solBalance = solItem;
    //         e.solPriceInfo = solPriceItem;
    //       }
    //       return e;
    //     }).toList());
    //
    //     completer.complete(walletModel);
    //   }, error: error);
    //
    //   return completer.future;
    // }

    getNetWorkHelper().syncExecute3<List<AccountInfoEntity>, List<AccountInfoEntity>, List<PriceInfoEntity>>(
      (cancelToken) => _getInfo(cancelToken),
      (cancelToken, item) async {
        List<AccountInfoEntity> arr = item;
        List<AccountInfoEntity> acc = [];

        final List<LockWalletItemModel> list = await getLockWalletModels();
        for (var i = 0; i < list.length; i++) {
          acc.add(AccountInfoEntity(
            publicKey: list[i].address,
            balance: AmountEntity(amount: list[i].amount, uiAmountString: list[i].amount.toString()),
            owner: WalletInfoEntity(publicKey: hasPublicKey),
            tokenInfo: TokenInfoEntity(
              name: 'Staika Lockup #${i + 1}',
              logoUrl: 'https://www.arweave.net/Mxb5JuKq8ZKAzWryrxn76e87cKlA89R-HeE0kFCh878?ext=png',
              symbol: 'STIK',
              publicKey: list[i].tokenAddress,
            ),
          ));
        }

        List<AccountInfoEntity> newlist = List.from(arr)..addAll(acc);

        return newlist;
      },
      (cancelToken, lockedWallet, mergedItem) {
        print(mergedItem.fold<String>('', (previousValue, element) => element.tokenInfo.publicKey.isNotEmpty ? "$previousValue,${element.tokenInfo.publicKey}" : element.tokenInfo.publicKey));
        return _getPriceInfo(cancelToken,
            mergedItem.fold<String>('', (previousValue, element) => element.tokenInfo.publicKey.isNotEmpty ? "$previousValue,${element.tokenInfo.publicKey}" : element.tokenInfo.publicKey));
      },
      (item, item2, item3) {
        final List<WalletItemModel> tempList = item2.map<WalletItemModel>((e) {
          final localFormat = DateFormat("MM.dd HH:mm");
          PriceInfoEntity priceInfoEntity = e.tokenInfo.symbol == 'SOL' ? item3.first : item3.last;

          final List<PriceInfoModel> priceInfo = priceInfoEntity.priceInfo.map<PriceInfoModel>((e) {
            return PriceInfoModel(
                price: e.price,
                volume24h: e.volume24h,
                currency: e.currency,
                fullyDilutedMarketCap: e.fullyDilutedMarketCap,
                lastUpdated: e.lastUpdated,
                marketCap: e.marketCap,
                marketCapDominance: e.marketCapDominance,
                percentChange1h: e.percentChange1h,
                percentChange7d: e.percentChange7d,
                percentChange24h: e.percentChange24h,
                volumeChange24h: e.volumeChange24h,
                isUp: e.percentChange1h >= 0,
                priceUI: NumberFormatUtil.getNumberToCommaFromCurrency(e.price, Currency.values.where((element) => element.name.toUpperCase() == e.currency).first),
                percentChange1hUI: e.percentChange1h.toStringAsFixed(2),
                marketCapDateTimeUI: e.lastUpdated == '' ? '' : localFormat.format(DateTime.parse(e.lastUpdated).toLocal()));
          }).toList();

          WalletItemModel walletItemModel =
              WalletItemModel(publicKey: e.publicKey, tokenInfo: e.tokenInfo, priceInfo: priceInfo, solBalance: e.balance, balance: e.balance, isNew: false, owner: e.owner, solPriceInfo: priceInfo);

          return walletItemModel;
        }).toList();

        final WalletItemModel walletItemModel = tempList.where((element) => element.tokenInfo.symbol == TokenType.sol.tokenName).last;
        final AmountEntity solItem = walletItemModel.balance;
        final List<PriceInfoModel> solPriceItem = walletItemModel.priceInfo;

        final WalletModel walletModel = WalletModel(
            itemList: tempList.map((e) {
          if (e.tokenInfo.symbol == TokenType.ezt.tokenName || e.tokenInfo.symbol == TokenType.stik.tokenName) {
            e.solBalance = solItem;
            e.solPriceInfo = solPriceItem;
          }
          return e;
        }).toList());
        completer.complete(walletModel);
      },
      error: error,
    );

    return completer.future;
  }

  Future<List<LockWalletItemModel>> getLockWalletModels({Function(String err)? error}) async {
    final Completer<List<LockWalletItemModel>> completer = Completer();
    final hasPublicKey = await _getLocalPublicKey();
    getNetWorkHelper().execute<List<LockWalletInfoEntity>>((cancelToken) => _lock.getLockWalletInfo(cancelToken, hasPublicKey), (value) {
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
    }, error: (error) {
      completer.completeError(error);
    });

    return completer.future;
  }

  Future<List<TransactionModel>> getTransactions({required String account, String cursor = '', required int size, Function(String err)? error}) async {
    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    final String? wallet = await localSaveUseCase.loadPublicKey();
    final Completer<List<TransactionModel>> completer = Completer();
    if (wallet == null) {
      completer.completeError('wallet 존재안함');
    }
    final Map<String, dynamic> tempMap = {
      'cursor': cursor,
      'size': size,
    }..removeWhere((key, value) => value == '');

    getNetWorkHelper().execute<List<TransactionEntity>>((cancelToken) => _transaction.getTransactions(cancelToken, wallet!, account, tempMap), (value) {
      final localFormat = DateFormat("yyyy.MM.dd HH:mm:ss");
      final List<TransactionModel> tempList = [];

      for (var e in value) {
        for (var e2 in e.type) {
          final TransactionType tempType = TransactionType.values.where((item) => item.name == e2).first;
          final String transactionAmount = _getTransactionAmount(tempType, e);
          final String transactionTypeUI = _getTransactionTypeUI(tempType, e);
          final String showNickName = _getShowNickName(tempType, e);
          final String showPublicKey = _getShowPublicKey(tempType, e);

          final TransactionModel model = TransactionModel(
            type: e.type,
            amount: e.amount,
            destination: e.destination,
            fee: e.fee,
            source: e.source,
            postBalance: e.postBalance,
            signature: e.signature,
            confirmationStatus: e.confirmationStatus,
            err: e.err,
            solScanUrl: e.solscanUrl,
            timestamp: localFormat.format(DateTime.parse(e.timestamp).toLocal()),
            transactionType: tempType,
            transactionAmountUI: transactionAmount,
            transactionTypeUI: transactionTypeUI,
            transactionMonitorUrl: e.transactionMonitorUrl,
            nickNameUI: showNickName,
            publicKeyUI: showPublicKey,
          );
          tempList.add(model);
        }
      }
      completer.complete(tempList);
    }, error: error);
    return completer.future;
  }

  String _getTransactionTypeUI(TransactionType tempType, TransactionEntity e) {
    if (e.err is String) {
      if ((e.err as String).isNotEmpty) {
        return TransactionType.error.text;
      }
    } else {
      if (e.err.isBlank ?? true) {
        return TransactionType.error.text;
      }
    }

    switch (tempType) {
      case TransactionType.IN:
      case TransactionType.OUT:
      case TransactionType.FEE:
        if (e.confirmationStatus != 'finalized') {
          return TransactionType.Ining.text;
        }
        return '완료';
      case TransactionType.Ining:
      case TransactionType.outing:
      case TransactionType.UNKNOWN:
      case TransactionType.error:
        return tempType.text;
    }
  }

  String _getTransactionAmount(TransactionType tempType, TransactionEntity e) {
    String transactionAmount = '';
    switch (tempType) {
      case TransactionType.IN:
      case TransactionType.Ining:
        transactionAmount = '+ ${e.amount.uiAmountString}';
        break;
      case TransactionType.OUT:
      case TransactionType.outing:
        transactionAmount = '- ${e.amount.uiAmountString}';
        break;
      case TransactionType.FEE:
        transactionAmount = '- ${e.fee.uiAmountString}';
        break;
      case TransactionType.UNKNOWN:
      case TransactionType.error:
        transactionAmount = TransactionType.UNKNOWN.text;
        break;
    }
    return transactionAmount;
  }

  String _getShowPublicKey(TransactionType tempType, TransactionEntity e) {
    String showPublicKey = '';
    switch (tempType) {
      case TransactionType.IN:
      case TransactionType.Ining:
        showPublicKey = e.source.publicKey;
        break;
      case TransactionType.FEE:
      case TransactionType.OUT:
      case TransactionType.outing:
        showPublicKey = e.destination.publicKey;
        break;
      case TransactionType.UNKNOWN:
        showPublicKey = TransactionType.UNKNOWN.text;
        break;
      case TransactionType.error:
        showPublicKey = TransactionType.UNKNOWN.text;
        break;
    }
    return showPublicKey;
  }

  String _getShowNickName(TransactionType tempType, TransactionEntity e) {
    String showNickName = '';
    switch (tempType) {
      case TransactionType.IN:
      case TransactionType.Ining:
        showNickName = e.source.owner.nickname;
        break;
      case TransactionType.FEE:
      case TransactionType.OUT:
      case TransactionType.outing:
        showNickName = e.destination.owner.nickname;
        break;
      case TransactionType.UNKNOWN:
      case TransactionType.error:
        showNickName = TransactionType.UNKNOWN.text;
        break;
    }
    return showNickName;
  }

  Future<WalletFeeEntity> getFee({required String account, required String destination, required String password}) async {
    final Completer<WalletFeeEntity> completer = Completer();
    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    final String? wallet = await localSaveUseCase.loadPublicKey();
    if (wallet == null) {
      completer.completeError('wallet 존재안함');
    }
    final SendTransferModel model = SendTransferModel(amount: 0, destination: destination, secretKey: password);
    getNetWorkHelper().execute<WalletFeeEntity>((cancelToken) => _fee.getFee(cancelToken, wallet!, account, model), (value) {
      final FeeState state = FeeState.values.where((element) => element.stateName.contains(value.destination.status)).first;
      switch (state) {
        case FeeState.notExist:
        case FeeState.available:
          value = value.copyWith(feeSumUI: value.fee.uiAmountString);
          break;
        case FeeState.notAvailable:
          completer.completeError(FeeState.notAvailable.description);
          break;
        case FeeState.unknown:
          completer.completeError(FeeState.unknown.description);
          break;
      }
      completer.complete(value);
    }, error: (error) => completer.completeError(error));
    return completer.future;
  }

  Future<WalletTransferEntity> postTransfer({required String account, required String destination, required String password, required double amount}) async {
    final Completer<WalletTransferEntity> completer = Completer();
    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    final String? wallet = await localSaveUseCase.loadPublicKey();
    if (wallet == null) {
      completer.completeError('wallet 존재안함');
    }
    final SendTransferModel model = SendTransferModel(amount: amount, secretKey: password, destination: destination);
    getNetWorkHelper().execute<WalletTransferEntity>((ct) => _transfer.postTransfer(ct, wallet!, account, model), (value) => completer.complete(value), error: (error) {
      completer.completeError(error);
    });
    return completer.future;
  }
}
