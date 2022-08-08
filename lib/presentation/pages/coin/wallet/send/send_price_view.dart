import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_price_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 6:56 오후
class SendPriceView extends BaseViewWidget<SendPriceController> {
  SendPriceView({Key? key})
      : super(key: key, controller: SendPriceController());

  @override
  Widget setAppbarTitleChildWidget(SendPriceController? controller) {
    controller!;
    controller.isTrigger.listen((key) {
      var height = getContext().size!.height * 0.75;
      showBottom(
          height: height, contentsWidget: _bottomSheetWidget(height: height));
    });
    return Obx(() {
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '1 ${controller.symbol.value}',
                style: const TextStyle(
                    fontSize: 14, color: Color.fromARGB(255, 142, 142, 142)),
              ),
              Text(
                ' ≈ ${controller.priceUI.value}',
                style: const TextStyle(
                    fontSize: 14, color: Color.fromARGB(255, 142, 142, 142)),
              ),
              Text(
                ' ${controller.increaseValue.value}',
                style: TextStyle(
                  fontSize: 14,
                  color: controller.increaseColor.value,
                ),
              ),
            ],
          ),
          Text(controller.marketCapDateTimeUI.value,
              style: const TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      );
    });
  }

  @override
  Widget buildChildWidget(SendPriceController? controller) {
    controller!;
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: Column(
        children: <Widget>[
          Expanded(
            flex: 13,
            child: Obx(() {
              return Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  Text(
                    controller.resultRx.value,
                    style: const TextStyle(
                      fontSize: 30,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '≈ ${controller.currencyString.value} ${controller
                        .priceTransaction.value}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Color.fromARGB(255, 142, 142, 142),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 251, 238, 218),
                        borderRadius: BorderRadius.circular(15.0)),
                    child: Text('전송 가능 수량 : ${controller.amountTakeFee.value}'),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0, bottom: 5.0),
                    child: Text(
                      controller.priceMessage.value,
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
          Container(
            height: 60,
            margin: const EdgeInsets.symmetric(vertical: 16.0),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.0),
                border: Border.all(
                    color: const Color.fromARGB(255, 225, 230, 235))),
            child: Obx(() {
              return Row(
                children: [
                  Container(
                    margin: const EdgeInsets.only(left: 12),
                    width: 36,
                    height: 36,
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(36 / 2),
                        child: Image.network(controller.logoUrl.value)),
                  ),
                  Expanded(
                    flex: 1,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text('잔액',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color.fromARGB(255, 142, 142, 142),
                            ),),
                          Text(controller.amountUI.value),
                          const Text('수수료 | 0.00005 SOL',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color.fromARGB(255, 142, 142, 142),
                            ),),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              PercentButton(
                percentText: '25%',
                onClick: () => controller.percentCalculator('25'),
              ),
              PercentButton(
                percentText: '50%',
                onClick: () => controller.percentCalculator('50'),
              ),
              PercentButton(
                percentText: '75%',
                onClick: () => controller.percentCalculator('75'),
              ),
              PercentButton(
                percentText: '100%',
                onClick: () => controller.percentCalculator('100'),
              ),
            ],
          ),
          Expanded(
            flex: 15,
            child: Column(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      NumberButton(
                        numberText: '1',
                        onClick: () => controller.addStringNumber('1'),
                      ),
                      NumberButton(
                        numberText: '2',
                        onClick: () => controller.addStringNumber('2'),
                      ),
                      NumberButton(
                        numberText: '3',
                        onClick: () => controller.addStringNumber('3'),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      NumberButton(
                        numberText: '4',
                        onClick: () => controller.addStringNumber('4'),
                      ),
                      NumberButton(
                        numberText: '5',
                        onClick: () => controller.addStringNumber('5'),
                      ),
                      NumberButton(
                        numberText: '6',
                        onClick: () => controller.addStringNumber('6'),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      NumberButton(
                        numberText: '7',
                        onClick: () => controller.addStringNumber('7'),
                      ),
                      NumberButton(
                        numberText: '8',
                        onClick: () => controller.addStringNumber('8'),
                      ),
                      NumberButton(
                        numberText: '9',
                        onClick: () => controller.addStringNumber('9'),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      NumberButton(
                        numberText: '.',
                        onClick: () => controller.dotCalculator(),
                      ),
                      NumberButton(
                        numberText: '0',
                        onClick: () => controller.addStringNumber('0'),
                      ),
                      NumberButton(
                        numberText: '<-',
                        onClick: () => controller.lastStringRemove(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(bottom: 25),
            height: 60,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  flex: 3,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(133, 50),
                      primary: const Color.fromARGB(255, 240, 240, 240),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                        )
                    ),
                    onPressed: () {
                      controller.initResultString();
                    },
                    child: const Text(
                      '초기화', style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  flex: 4,
                  child: Obx(() {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(133, 50),
                        primary: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        )
                      ),
                      onPressed:
                      controller.isFeeCheck.isTrue
                          ? () =>  controller.inputPassword()
                          : null,
                      child: const Text(
                        '보내기',
                        style: TextStyle(color: Colors.white),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomSheetWidget({required double height}) {
    return Column(
      children: <Widget>[
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 20),
                  child: Obx(() {
                    return Text(controller!.resultMsg.value,
                      style: const TextStyle(
                          fontSize: 16,
                          color: Color.fromARGB(255, 123, 123, 123)),
                    );
                  }),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      margin: const EdgeInsets.only(left: 12, right: 6),
                      width: 36,
                      height: 36,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15.0),
                        child: Image.network(controller!.logoUrl.value),
                      ),
                    ),
                    Text(
                      '${controller!.resultRx.value} ${controller!.symbol
                          .value}',
                      style: const TextStyle(fontSize: 26),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: Text(
                    '≈ ${controller!.currencyString.value} ${controller!
                        .priceTransaction.value}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Color.fromARGB(255, 142, 142, 142),
                    ),
                  ),
                ),
                Obx(() {
                  return Container(
                    margin: const EdgeInsets.only(top: 20, left: 20, right: 20),
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 239, 239, 239),
                        borderRadius: BorderRadius.circular(15.0)),
                    child: Text(
                      style: const TextStyle(fontSize: 16),
                      controller!.recipient.value,
                      maxLines: 1,
                    ),

                  );
                }),
                /*Container(
                  margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      const Text(
                        '수량',
                        style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                      ),
                      Text(
                        '${controller!.resultRx.value} ${controller!.symbol.value}',
                        style: const TextStyle(
                            fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                      ),
                    ],
                  ),
                ),*/
                Container(
                  margin: const EdgeInsets.only(left: 20, right: 20, top: 50),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      const Text(
                        '예상 송금 수수료',
                        style: TextStyle(fontSize: 16,
                            color: Color.fromARGB(255, 123, 123, 123)),
                      ),
                      Text(
                        controller!.fee.value,
                        style: const TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 123, 123, 123)),
                      ),
                    ],
                  ),
                ),
                Obx(() {
                  return Visibility(
                    visible: controller!.notExistMessage.isNotEmpty &&
                        controller!.isShortage.isFalse,
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(
                              width: 1,
                              color: const Color.fromARGB(255, 239, 239, 239)
                          ),
                          borderRadius: const BorderRadius.all(
                              Radius.circular(5.0)
                          )
                      ),
                      margin: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                const Text(
                                  '계정 생성 수수료',
                                  style: TextStyle(fontSize: 16,
                                      color: Color.fromARGB(255, 231, 0, 0)),
                                ),
                                Text(
                                  controller!.creationDestinationFee.value,
                                  style: const TextStyle(
                                      fontSize: 16,
                                      color: Color.fromARGB(255, 231, 0, 0)),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            color: const Color.fromARGB(255, 241, 244, 245),
                            child: Row(
                              children: [
                                Checkbox(value: controller!.isAgreement.value,
                                    onChanged: (value) {
                                      controller!.agreementCheck(value!);
                                    }
                                ),
                                Expanded(
                                  child: Container(
                                    margin: const EdgeInsets.only(
                                        right: 10.0, top: 10.0, bottom: 10.0),
                                    child: Text(controller!.notExistMessage.value,
                                      style: const TextStyle(
                                          color: Color.fromARGB(255, 38, 38, 38)),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                /*Container(margin: const EdgeInsets.symmetric(vertical: 20),
                    child: const Divider()),*/
                /*Container(
                  margin: const EdgeInsets.only(left: 20, right: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      const Text(
                        '총 출금액',
                        style: TextStyle(fontSize: 16),
                      ),
                      Text(
                        controller!.totalWithdrawal.value,
                        style: const TextStyle(
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),*/
                /*Container(
                  margin: const EdgeInsets.only(left: 20, right: 20, top: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      const SizedBox(),
                      Text(
                        '≈ ₩ ${controller!.priceUI.value}',
                        style: const TextStyle(
                            fontSize: 14, color: Color.fromARGB(255, 123, 123, 123)),
                      ),
                    ],
                  ),
                ),*/
                Obx(() {
                  return Visibility(
                    visible: controller!.isShortage.isTrue,
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.all(10),
                            child: Text(
                              controller!.shortageMessage.value,
                              style: const TextStyle(color: Colors.red),
                              textAlign: TextAlign.center,

                            ),
                          ),
                        )
                      ],
                    ),
                  );
                }),
                Container(
                    margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
                    child: const Text(
                      '· 송금이 완료되면 취소할 수 없습니다.\n· 위 자산을 지원하지 않는 서비스로 보내거나, 클레이튼 외 다른 플랫폼     주소로 보낼 시 자산을 복구할 수 없습니다. (변경 필요)',
                      style: TextStyle(fontSize: 12,
                          color: Color.fromARGB(255, 163, 163, 163)),
                    )),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 70,
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(left: 15, right: 15, top: 20),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(133, 45),
                          primary: const Color.fromARGB(255, 240, 240, 240),
                        ),
                        onPressed: () {
                          Get.back();
                        },
                        child: const Text(
                          '취소',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ),
                    Obx(() {
                      return Visibility(
                        visible: controller!.isNext.value,
                        child: const SizedBox(
                          width: 10,
                        ),
                      );
                    }),
                    Obx(() {
                      return Visibility(
                        visible: controller!.isNext.value,
                        child: Expanded(
                            flex: 4,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(133, 45),
                                primary: Colors.black,
                              ),
                              onPressed: () {
                                controller?.next();
                              },
                              child: const Text(
                                '보내기',
                                style: TextStyle(color: Colors.white),
                              ),
                            )),
                      );
                    })
                  ],
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}

class NumberButton extends StatelessWidget {
  final String numberText;
  final GestureTapCallback onClick;

  const NumberButton({Key? key, required this.numberText, required this.onClick})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.only(right: 5, bottom: 7),
        child: Ink(
          height: 62,
          child: InkWell(
            borderRadius: BorderRadius.circular(6),
            onTap: onClick,
            child: Center(
                child: Text(
                  numberText,
                  style: TextStyle(fontSize: 26),
                )),
          ),
        ),
      ),
    );
  }
}

class PercentButton extends StatelessWidget {
  final String percentText;
  final GestureTapCallback onClick;

  const PercentButton({Key? key, required this.percentText, required this.onClick})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 5.0, bottom: 10.0),
      child: Ink(
        width: 80,
        height: 35,
        decoration: BoxDecoration(
            color: const Color.fromARGB(255, 239, 239, 239),
            borderRadius: BorderRadius.circular(10.0)),
        child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: onClick,
            child: Center(child: Text(percentText))),
      ),
    );
  }
}
