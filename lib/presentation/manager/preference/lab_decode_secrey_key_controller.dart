import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:solana_web3/solana_web3.dart';
import 'package:staika_app/data/models/test_wallet_create_model.dart';
import 'package:staika_app/data/models/test_wallet_info_model.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/creation_wallet_password_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/verification_private_key_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class LabDecodeSecretKeyController extends BaseGetXController {
  final VerificationPrivateKeyUseCase useCase = VerificationPrivateKeyUseCase();
  final CreationWalletPasswordUseCase creationWalletPasswordUseCase = CreationWalletPasswordUseCase();
  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
  final WalletRepositoryImpl _walletRepo = WalletRepositoryImpl();
  final TextEditingController passwordController = TextEditingController();

  final String testEmail = 'zicnet004@gmail.com';
  final String testPassword = '!!qhd0328';
  final RxString password = RxString('');
  final Rx<FormStatus> formStatus = Rx(FormStatus.empty);
  final String testSecretKey = 'LTYYb5Fl7tzSW+8td1FUDdd2VVhD6ZuSY8N1YEWQcRL/e/Kq+zL2Fs9uZ4LEAqsF2pa+RyCXB6GJRpoDHnzhoxrwg9IaUS7AQ2MHAz1p4mrUY0dbd67RaRx9kCMyj8KE';
  final RxnString decodedSecretKey = RxnString(null);
  final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
  final Rx<AndroidDeviceInfo?> androidInfo = Rx(null);
  final Rx<IosDeviceInfo?> iosInfo = Rx(null);
  final RxList<dynamic> emailList = RxList.empty();
  late final RxString selectedEmail = RxString('');
  final RxList<String> decodedSecretKeyList = RxList.empty();
  final RxBool isCreatingWallets = RxBool(false);
  final RxBool isFetchingEmails = RxBool(false);
  final RxBool isFetchingWallets = RxBool(false);

  @override
  List<BaseUseCase> creationUseCase() {
    return List.empty();
  }

  @override
  void onInit() async {
    await getDeviceInfo();
    decryptHardcodedUserKey();
    await getEmails();
    selectedEmail.value = emailList.first;
    super.onInit();
  }

  Future<void> getDeviceInfo() async {
    if (Platform.isAndroid) {
      androidInfo.value = await deviceInfo.androidInfo;
    } else {
      iosInfo.value = await deviceInfo.iosInfo;
    }
  }

  void decryptHardcodedUserKey() {
    decodedSecretKey.value = useCase.decrypt(testSecretKey, testEmail, testPassword);
  }

  void updatePassword() {
    formStatus.value = creationWalletPasswordUseCase.updatePassword(passwordController.text);
    password.value = passwordController.text;
  }

  void createTestWallet() async {
    isCreatingWallets.value = true;

    for (int i = 0; i < 100; i++) {
      TestWalletCreateModel model = await createBody(getKeyPair());
      _walletRepo.createTestWallet(CancelToken(), model);
      await Future.delayed(const Duration(seconds: 1));
    }
    isCreatingWallets.value = false;

    await getEmails();
    passwordController.clear();
    password.value = '';
  }

  Keypair getKeyPair() {
    return Keypair.generateSync();
  }

  Future<TestWalletCreateModel> createBody(Keypair keypair) async {
    String email = await localSaveUseCase.loadEmail() ?? '';
    String encryptSecretKey = useCase.encrypt(base58.encode(keypair.secretKey), email, password.value);
    return TestWalletCreateModel(
      secretKey: encryptSecretKey,
      email: email,
      password: password.value,
      address: keypair.publicKey.toBase58(),
    );
  }

  Future<void> getEmails() async {
    isFetchingEmails.value = true;
    emailList.removeRange(0, emailList.length);
    dynamic emails = await _walletRepo.getTestEmails(CancelToken());
    for (dynamic item in emails) {
      Map res = item as Map;
      emailList.add(res['email']);
    }
    isFetchingEmails.value = false;
  }

  void selectEmail(String? email) {
    selectedEmail.value = email!;
    decodedSecretKeyList.removeRange(0, decodedSecretKeyList.length);
  }

  void initDecodingTest() async {
    isFetchingWallets.value = true;
    decodedSecretKeyList.removeRange(0, decodedSecretKeyList.length);

    List<TestWalletInfoModel> testWallets = await _walletRepo.getTestWallets(CancelToken(), selectedEmail.value);
    for (TestWalletInfoModel wallet in testWallets) {
      print(wallet.toJson());
      String decodedString = useCase.decrypt(wallet.secretKey, wallet.email, wallet.password) ?? "";
      decodedSecretKeyList.add(decodedString);
    }
    isFetchingWallets.value = false;
  }
}
