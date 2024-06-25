import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:staika_app/core/helpers.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_nft_completion_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/21
/// Time: 6:28 오후
class SendNftCompletionView extends BaseViewWidget<SendNftCompletionController> {
  SendNftCompletionView({Key? key}) : super(key: key, controller: SendNftCompletionController(), disableSafeArea: true);

  @override
  bool setIsLeadingShow({bool isLeadingShow = true}) {
    return false;
  }

  @override
  Widget buildChildWidget(SendNftCompletionController? controller) {
    controller!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  Obx(() {
                    return Container(
                      margin: const EdgeInsets.only(top: 20),
                      width: 90,
                      height: 90,
                      child: controller.finishNetwork.isTrue ? Lottie.asset(controller.animationSrc.value, repeat: false) : const CircularProgressIndicator(),
                    );
                  }),
                  Container(
                    margin: const EdgeInsets.only(top: 30),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Obx(() {
                      return Text(
                        controller.resultMessage.value,
                        style: TextStyle(fontSize: 20, color: controller.resultColor.value),
                      );
                    }),
                  ),
                  Obx(() {
                    return Text(
                      removeSerialNumberString(controller.nftEvent.value.nftItem.name!),
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  }),
                  Container(
                    margin: const EdgeInsets.only(
                      top: 50,
                      left: 50,
                      right: 50,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xfff7f8fa),
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    child: Obx(() {
                      return Text(
                        controller.address.value,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Color(0xFF010101),
                        ),
                        textAlign: TextAlign.center,
                      );
                    }),
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 20, right: 20, top: 100),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          Lang.current.estimated_transaction_fee,
                          style: const TextStyle(fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                        ),
                        Obx(() {
                          return Text(
                            controller.sendFee.value,
                            style: const TextStyle(fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                          );
                        }),
                      ],
                    ),
                  ),
                  Container(
                      margin: const EdgeInsets.only(top: 15),
                      child: const Divider(
                        color: Color(0xffEFEFEF),
                      )),
                  Container(
                    margin: const EdgeInsets.only(left: 20, right: 20, top: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Text(
                            Lang.current.balance_after_transaction,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Obx(() {
                            return SizedBox(
                              height: 30,
                              child: FittedBox(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  controller.remainBalance.value,
                                  style: const TextStyle(
                                    fontSize: 20,
                                  ),
                                  textAlign: TextAlign.right,
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 20, right: 20, top: 4, bottom: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        const SizedBox(),
                        Obx(() {
                          return Text(
                            controller.remainBalanceCurrency.value,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color.fromARGB(255, 123, 123, 123),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                  Obx(() {
                    return Visibility(
                      visible: controller.errorMessage.isNotEmpty,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
                        child: Text(
                          controller.errorMessage.value,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color.fromARGB(255, 255, 38, 38),
                            fontSize: 16,
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
        Obx(() {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 20),
            height: 60,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
              ),
              onPressed: controller.finishNetwork.isTrue
                  ? () {
                      controller.completionButtonClick();
                    }
                  : null,
              child: Text(Lang.current.confirm),
            ),
          );
        })
      ],
    );
  }
}
