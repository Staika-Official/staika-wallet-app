import 'dart:async';

import 'package:dio/dio.dart';
import 'package:email_validator/email_validator.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/models/send_transfer_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/account_info_entity.dart';
import 'package:staika_app/domain/entity/amount_entity.dart';
import 'package:staika_app/domain/entity/price_Info_entity.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/entity/wallet_fee_entity.dart';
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

  Future<List<AccountInfoEntity>> _getInfo(CancelToken token) async {
    return _account.getAccountInfo(token, await _getLocalPublicKey());
  }

  Future<String> _getLocalPublicKey() async{
    final LocalSaveUseCase saveUseCase = LocalSaveUseCase();
    final String? publicKey = await saveUseCase.loadPublicKey();
    return publicKey ?? '';
  }
  Future<List<PriceInfoEntity>> _getPriceInfo(CancelToken token, String mint) {
    return _priceRepo.getPriceInfo(token, mint);
  }

  Future<WalletModel> getWalletModels({Function(String err)? error}) async{
    Completer<WalletModel> completer = Completer();
    final hasPublicKey = await _getLocalPublicKey();
    if(hasPublicKey.isEmpty){
      completer.completeError('지갑 없음 에러');

    }
    getNetWorkHelper().syncExecute2<List<AccountInfoEntity>, List<PriceInfoEntity>>((cancelToken) => _getInfo(cancelToken), (cancelToken, item) {
      final StringBuffer sb = StringBuffer();
      item.asMap().forEach((index, value) {
        sb.write(value.tokenInfo.publicKey.isEmpty ? '' : value.tokenInfo.publicKey);
        if (index < item.length - 1) {
          sb.write(',');
        }
      });
      return _getPriceInfo(cancelToken, sb.toString());
    }, (item, item2) {
      final List<WalletItemModel> tempList = [];
      item.asMap().forEach((index, value) {
        final List<PriceInfoModel> priceInfo = [];
        final localFormat = DateFormat("MM.dd HH:mm");
        item2[index].priceInfo.asMap().forEach((priceIndex, priceValue) {
          final PriceInfoModel priceInfoModel = PriceInfoModel(
              price: item2[index].priceInfo[priceIndex].price,
              volume24h: item2[index].priceInfo[priceIndex].volume24h,
              currency: item2[index].priceInfo[priceIndex].currency,
              fullyDilutedMarketCap: item2[index].priceInfo[priceIndex].fullyDilutedMarketCap,
              lastUpdated: item2[index].priceInfo[priceIndex].lastUpdated,
              marketCap: item2[index].priceInfo[priceIndex].marketCap,
              marketCapDominance: item2[index].priceInfo[priceIndex].marketCapDominance,
              percentChange1h: item2[index].priceInfo[priceIndex].percentChange1h,
              percentChange7d: item2[index].priceInfo[priceIndex].percentChange7d,
              percentChange24h: item2[index].priceInfo[priceIndex].percentChange24h,
              volumeChange24h: item2[index].priceInfo[priceIndex].volumeChange24h,
              isUp: item2[index].priceInfo.isEmpty ? false : item2[index].priceInfo[priceIndex].percentChange1h >= 0,
              priceUI: NumberFormatUtil.getNumberToCommaFromCurrency(item2[index].priceInfo[priceIndex].price, Currency.values.where((element) => element.index == priceIndex).first),
              percentChange1hUI: item2[index].priceInfo[priceIndex].percentChange1h.toStringAsFixed(2),
              marketCapDateTimeUI: item2[index].priceInfo[priceIndex].lastUpdated == '' ? '' : localFormat.format(DateTime.parse(item2[index].priceInfo[priceIndex].lastUpdated).toLocal()));
          priceInfo.add(priceInfoModel);
        });
        tempList.add(WalletItemModel(
            publicKey: value.publicKey,
            tokenInfo: value.tokenInfo,
            priceInfo: priceInfo,
            solBalance: value.balance,
            balance: value.balance,
            isNew: false,
            owner: value.owner,
            solPriceInfo: priceInfo));
      });
      final AmountEntity solItem = tempList.where((element) => element.tokenInfo.symbol == TokenType.sol.tokenName).last.balance;
      final List<PriceInfoModel> solPriceItem = tempList.where((element) => element.tokenInfo.symbol == TokenType.sol.tokenName).last.priceInfo;

      final WalletModel walletModel = WalletModel(
          itemList: tempList.map((e) {
        if (e.tokenInfo.symbol == TokenType.ezt.tokenName || e.tokenInfo.symbol == TokenType.stik.tokenName) {
          e.solBalance = solItem;
          e.solPriceInfo = solPriceItem;
        }
        return e;
      }).toList());
      completer.complete(walletModel);
    }, error: error);

    return completer.future;
  }

  Future<List<TransactionModel>> getTransactions({required String account, String cursor = '', Function(String err)? error}) async {
    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    final String? wallet = await localSaveUseCase.loadPublicKey();
    final Completer<List<TransactionModel>> completer = Completer();
    if (wallet == null) {
      completer.completeError('wallet 존재안함');
    }
    final Map<String, dynamic> tempMap = {
      'cursor': cursor,
      'size': 5,
    }..removeWhere((key, value) => value == '');

    getNetWorkHelper().execute<List<TransactionEntity>>((cancelToken) => _transaction.getTransactions(cancelToken, wallet!, account, tempMap), (value) {
      final localFormat = DateFormat("yyyy.MM.dd HH:mm:ss");
      final List<TransactionModel> tempList = [];
      for (var e in value) {
        for (var e2 in e.type) {
          final TransactionType tempType = TransactionType.values.where((item) => item.name == e2).first;
          final String transactionAmount = _getTransactionAmount(tempType, e);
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

  String _getTransactionAmount(TransactionType tempType, TransactionEntity e) {
    String transactionAmount = '';
    switch (tempType) {
      case TransactionType.IN:
        transactionAmount = '+ ${e.amount.uiAmountString}';
        break;
      case TransactionType.OUT:
        transactionAmount = '- ${e.amount.uiAmountString}';
        break;
      case TransactionType.FEE:
        transactionAmount = '- ${e.fee.uiAmountString}';
        break;
      case TransactionType.UNKNOWN:
        transactionAmount = TransactionType.UNKNOWN.text;
        break;
    }
    return transactionAmount;
  }


  String _getShowPublicKey(TransactionType tempType, TransactionEntity e){
    String showPublicKey = '';
    switch (tempType) {
      case TransactionType.IN:
        showPublicKey = e.source.publicKey;
        break;
      case TransactionType.FEE:
      case TransactionType.OUT:
      showPublicKey = e.destination.publicKey;
        break;
      case TransactionType.UNKNOWN:
        showPublicKey = TransactionType.UNKNOWN.text;
        break;
    }
    return showPublicKey;
  }

  String _getShowNickName(TransactionType tempType, TransactionEntity e){
    String showNickName = '';
    switch (tempType) {
      case TransactionType.IN:
        showNickName = e.source.owner.nickname;
        break;
      case TransactionType.FEE:
      case TransactionType.OUT:
        showNickName = e.destination.owner.nickname;
        break;
      case TransactionType.UNKNOWN:
        showNickName = TransactionType.UNKNOWN.text;
        break;
    }
    return showNickName;
  }

  Future<WalletFeeEntity> getFee({required String account, required String destination, required String password, Function(String errormessage)? func}) async {
    final Completer<WalletFeeEntity> completer = Completer();
    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    final String? wallet = await localSaveUseCase.loadPublicKey();
    if (wallet == null) {
      completer.completeError('wallet 존재안함');
      if (func != null) {
        func('wallet 존재안함');
      }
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
          if (func != null) {
            func(FeeState.notAvailable.description);
          }
          break;
        case FeeState.unknown:
          if (func != null) {
            func(FeeState.unknown.description);
          }
          break;
      }
      completer.complete(value);
    });
    return completer.future;
  }

  Future<WalletTransferEntity> postTransfer({required String account, required String destination, required String password, required double amount, Function(String err)? error}) async {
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
