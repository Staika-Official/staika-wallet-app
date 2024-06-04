import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/common/number_format.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/text_with_midellipsis.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_price_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 6:56 오후
class SendPriceView extends BaseViewWidget<SendPriceController> {
  SendPriceView({Key? key}) : super(key: key, controller: SendPriceController());

  @override
  Widget setAppbarTitleChildWidget(SendPriceController? controller) {
    controller!.addStreamSubscription('isTrigger', controller.isTrigger.listen((key) {
      var height = getContext().size!.height * 0.75;
      showBottom(
        height: height,
        contentsWidget: _bottomSheetWidget(height: height),
        isDismissible: false,
        enableDrag: false,
      );
    }));
    return Obx(() {
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '1 ${controller.walletItem.value?.symbol! ?? ''}',
                style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 142, 142, 142)),
              ),
              Text(
                ' ≈ ${controller.getOneTokenPriceString(controller.walletItem.value)}',
                style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 142, 142, 142)),
              ),
              Text(
                ' ${controller.getPercentageChange(controller.walletItem.value)}%${controller.getUpDownCaret(controller.walletItem.value)}',
                style: TextStyle(
                  fontSize: 14,
                  color: controller.getColor(controller.walletItem.value),
                ),
              ),
            ],
          ),
          Text(controller.getQuoteTime(controller.walletItem.value), style: const TextStyle(fontSize: 10, color: Colors.grey)),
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
                    controller.calculatedUIAmount.value,
                    style: const TextStyle(
                      fontSize: 30,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '≈ ${controller.currencyString.value} ${controller.priceTransaction.value}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Color.fromARGB(255, 142, 142, 142),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(color: const Color.fromARGB(255, 251, 238, 218), borderRadius: BorderRadius.circular(15.0)),
                    child: Text('${Lang.current.transferable_balance} : ${controller.getTransferableBalance(controller.walletItem.value)}'),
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
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15.0), border: Border.all(color: const Color.fromARGB(255, 225, 230, 235))),
            child: Obx(() {
              return Row(
                children: [
                  Container(
                    margin: const EdgeInsets.only(left: 12),
                    width: 36,
                    height: 36,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(36 / 2),
                      child: controller.walletItem.value?.logoUrl != null && controller.walletItem.value!.logoUrl!.isNotEmpty && controller.walletItem.value!.logoUrl!.startsWith('http')
                          ? CachedNetworkImage(
                              imageUrl: controller.walletItem.value!.logoUrl!,
                              placeholder: (context, url) => const CircularProgressIndicator(),
                              errorWidget: (context, url, error) => const Icon(Icons.error),
                            )
                          : const SizedBox(),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            Lang.current.balance,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color.fromARGB(255, 142, 142, 142),
                            ),
                          ),
                          Text(controller.balanceTransaction.value),
                          // Text(
                          //   '${Lang.current.commission} | 0.000005 SOL',
                          //   style: const TextStyle(
                          //     fontSize: 12,
                          //     color: Color.fromARGB(255, 142, 142, 142),
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      backgroundColor: const Color.fromARGB(255, 240, 240, 240),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      controller.initResultString();
                    },
                    child: Text(
                      Lang.current.reset,
                      style: const TextStyle(color: Colors.black),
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
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 0,
                      ),
                      onPressed: controller.isFeeCheck.isTrue ? () => controller.inputPassword() : null,
                      child: Text(
                        Lang.current.send,
                        style: const TextStyle(color: Colors.white),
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
                    return Text(
                      controller!.resultMsg.value,
                      style: const TextStyle(fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                    );
                  }),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Obx(() {
                      return Container(
                        margin: const EdgeInsets.only(left: 12, right: 6),
                        width: 36,
                        height: 36,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: controller!.walletItem.value?.logoUrl != null && controller!.walletItem.value!.logoUrl!.isNotEmpty && controller!.walletItem.value!.logoUrl!.startsWith('http')
                              ? CachedNetworkImage(
                                  imageUrl: controller!.walletItem.value!.logoUrl!,
                                  placeholder: (context, url) => const CircularProgressIndicator(),
                                  errorWidget: (context, url, error) => const Icon(Icons.error),
                                )
                              : const SizedBox(),
                        ),
                      );
                    }),
                    Text(
                      '${controller!.calculatedUIAmount.value} ${controller!.walletItem.value!.symbol!}',
                      style: const TextStyle(fontSize: 26),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: Text(
                    '≈ ${controller!.currencyString.value} ${controller!.priceTransaction.value}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Color.fromARGB(255, 142, 142, 142),
                    ),
                  ),
                ),
                Obx(() {
                  return Container(
                    margin: const EdgeInsets.only(top: 10, left: 20, right: 20),
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(color: const Color.fromARGB(255, 239, 239, 239), borderRadius: BorderRadius.circular(15.0)),
                    child: TextWithMidEllipsis(
                      controller!.recipient.value,
                      textAlign: TextAlign.start,
                      isFirstAndLastBold: !controller!.recipient.value.contains('@') && controller!.recipient.value.length > 10,
                      style: const TextStyle(fontSize: 16),
                    ),
                  );
                }),
                Container(
                  margin: const EdgeInsets.only(left: 30, right: 30, top: 30),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        Lang.current.estimated_transaction_fee,
                        style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 123, 123, 123)),
                      ),
                      Text(
                        NumberFormatUtil.removeTrailingZero(controller!.fee.value),
                        style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 123, 123, 123)),
                      ),
                    ],
                  ),
                ),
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
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
        Container(
            margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
            child: Text(
              Lang.current.transfer_irreversible,
              style: const TextStyle(fontSize: 12, color: Color.fromARGB(255, 163, 163, 163)),
              textAlign: TextAlign.start,
            )),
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
                      child: MaterialButton(
                        height: 60,
                        elevation: 0,
                        color: Color.fromARGB(255, 240, 240, 240),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          Get.back();
                        },
                        child: Text(
                          Lang.current.cancel,
                          style: const TextStyle(color: Colors.black),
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
                          child: MaterialButton(
                            height: 60,
                            elevation: 0,
                            color: Colors.black,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                            ),
                            onPressed: () {
                              if (controller!.isConnectedToNetwork) {
                                controller!.next();
                              } else {
                                showSnackBar(contentText: Lang.current.check_internet);
                              }
                            },
                            child: Text(
                              Lang.current.send,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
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

  const NumberButton({Key? key, required this.numberText, required this.onClick}) : super(key: key);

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
              style: const TextStyle(fontSize: 26),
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

  const PercentButton({Key? key, required this.percentText, required this.onClick}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: 70,
      ),
      margin: const EdgeInsets.only(top: 5.0, bottom: 10.0),
      child: Ink(
        width: 80,
        height: 35,
        decoration: BoxDecoration(color: const Color.fromARGB(255, 239, 239, 239), borderRadius: BorderRadius.circular(10.0)),
        child: InkWell(borderRadius: BorderRadius.circular(10), onTap: onClick, child: Center(child: Text(percentText))),
      ),
    );
  }
}
