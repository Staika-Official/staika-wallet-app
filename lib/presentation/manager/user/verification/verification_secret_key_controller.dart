import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/verificaion_secret_key_usecase.dart';
import 'package:staika_app/domain/use_cases/verification_private_key_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class VerificationSecretKeyController extends BaseGetXController {
  final VerificationSecretKeyUseCase _useCase = VerificationSecretKeyUseCase();
  final VerificationPrivateKeyUseCase _verificationPrivateKeyUseCase = VerificationPrivateKeyUseCase();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  final Rx<FormStatus> passwordFormStatus = Rx(FormStatus.empty);

  RxBool get isEnableNext {
    return RxBool(passwordFormStatus.value == FormStatus.sufficient);
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return [_useCase];
  }

  updatePassword(String password) {
    passwordFormStatus.value = _useCase.updatePassword(password);
  }

  Future<EncryptionState> validateEncryption() async {
    final Completer<EncryptionState> completer = Completer();
    String? secretKey = await _localSaveUseCase.loadSecretKey();
    String? email = await _localSaveUseCase.loadEmail();

    String decrypted = _verificationPrivateKeyUseCase.decrypt(secretKey!, email!, _useCase.getPassword()) ?? '';
    // String decrypted = _verificationPrivateKeyUseCase.decrypt(
    //         'LTYYb5Fl7tzSW+8td1FUDdd2VVhD6ZuSY8N1YEWQcRL/e/Kq+zL2Fs9uZ4LEAqsF2pa+RyCXB6GJRpoDHnzhoxrwg9IaUS7AQ2MHAz1p4mrUY0dbd67RaRx9kCMyj8KE', 'zicnet004@gmail.com', '!!qhd0328') ??
    //     '';
    if (decrypted != '') {
      try {
        const Utf8Decoder(allowMalformed: false).convert(decrypted.codeUnits);
        completer.complete(EncryptionState.valid);
      } catch (e) {
        completer.complete(EncryptionState.malformed);
      }
    } else {
      completer.complete(EncryptionState.incorrectPassword);
    }

    return completer.future;
  }

  void nextStep() async {
    EncryptionState encryptionState = await validateEncryption();
    switch (encryptionState) {
      case EncryptionState.valid:
        _showBottom(encryptionState, title: Lang.current.key_verified, callback: () => requestPatchVerification());
        break;
      case EncryptionState.incorrectPassword:
        _showBottom(encryptionState, title: Lang.current.incorrect_password_reenter, callback: () => Get.back());
        break;
      case EncryptionState.malformed:
        _showBottom(encryptionState, title: Lang.current.key_malformed, desc: Lang.current.need_to_recreate_wallet, callback: () async {
          await _localSaveUseCase.saveSignInStep(step: SignInStep.password);
          Get.offAllNamed(Routes.joinCreationWalletPassword);
        });
        break;
    }
  }

  Future<void> requestPatchVerification() async {
    await _useCase.verifyWallet().then(
      (_) async {
        await _localSaveUseCase.saveSignInStep(step: SignInStep.complete);
        Get.offAllNamed(Routes.coinList);
      },
      onError: (message) => sendErrorMessage(message),
    );
  }

  void _showBottom(EncryptionState encryptionState, {required String title, String? desc, required VoidCallback callback}) {
    Get.bottomSheet(
      isScrollControlled: true,
      Wrap(
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: <Widget>[
                Column(
                  children: <Widget>[
                    Container(
                      margin: const EdgeInsets.only(top: 70, bottom: 30),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      width: 60,
                      height: 60,
                      clipBehavior: Clip.antiAlias,
                      child: encryptionState != EncryptionState.valid
                          ? const Image(
                              image: AssetImage("assets/images/ic_alert.png"),
                              fit: BoxFit.cover,
                            )
                          : SvgPicture.asset(
                              'assets/images/icons/icon_check_all_checked.svg',
                              width: 60,
                              height: 60,
                            ),
                    ),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 22,
                      ),
                    ),
                    if (desc != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 20, bottom: 70),
                        child: Text(
                          desc,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Color(0xff7b7b7b),
                          ),
                        ),
                      ),
                  ],
                ),
                Container(
                  height: 60,
                  width: double.infinity,
                  margin: EdgeInsets.only(left: 20.0, right: 20.0, bottom: 35.0, top: desc != null ? 0 : 70),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                    onPressed: callback,
                    child: Text(Lang.current.confirm),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
