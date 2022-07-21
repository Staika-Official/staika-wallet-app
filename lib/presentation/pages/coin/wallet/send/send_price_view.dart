import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/coin/main/coin_main_componet_controller.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_price_controller.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_password_confirm_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 6:56 오후
class SendPriceView extends BaseViewWidget<SendPriceController> {
  SendPriceView({Key? key}) : super(key: key, controller: SendPriceController());

  @override
  Widget setAppbarTitleChildWidget(SendPriceController? controller) {
    controller!;
    return Obx(() {
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '1 ${controller.walletItem.value.tokenInfo.symbol}',
                style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 142, 142, 142)),
              ),
              Text(
                ' ≈ ₩ ${controller.walletItem.value.priceInfo.priceUI}',
                style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 142, 142, 142)),
              ),
              Text(
                ' ${controller.walletItem.value.isUp ? '+' : ''}${controller.walletItem.value
                    .priceInfo
                    .percentChange1hUI}%${controller.walletItem.value.isUp ? '▲' : '▼'}',
                style: TextStyle(
                    fontSize: 14,
                    color:
                    controller.walletItem.value.isUp ? const Color.fromARGB(255, 232, 0, 0) : Colors
                        .blueAccent),
              )
            ],
          ),
          Text('${controller.walletItem.value.priceInfo.marketCapDateTimeUI} (CoinMarketCap)',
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
                  Text(controller.resultRx.value,
                    style: const TextStyle(
                      fontSize: 30,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Text('≈ ₩ ${controller.walletItem.value.priceUI}',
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
                    child: Text('전송 가능 수량 : ${controller.maxValue.value}'),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 5.0, bottom: 5.0),
                    child: Text('잔액이 부족합니다.',
                      style: TextStyle(color: Colors.red,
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
                border: Border.all(color: const Color.fromARGB(255, 225, 230, 235))),
            child: Obx(() {
              return Row(
                children: [
                  Container(
                    margin: const EdgeInsets.only(left: 12),
                    width: 36,
                    height: 36,
                    child: Image.network(controller.walletItem.value.tokenInfo.logoUrl),
                  ),
                  Expanded(
                    flex: 1,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text('잔액'),
                          Text('${controller.walletItem.value.priceInfo.price *
                              controller.walletItem.value.balance.amount }'),
                          Text('수수료 | ${controller.fee.value.feeSumUI }'),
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
          SizedBox(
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
                    ),
                    onPressed: () {
                      controller.initResultString();
                    },
                    child: const Text(
                      '초기화',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  flex: 4,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(133, 50),
                      primary: Colors.black,
                    ),
                    onPressed: () {
                      var height = getContext().size!.height * 0.6;
                      showBottom(
                          height: height,
                          contentsWidget:
                          _bottomSheetWidget(
                              height: height, amount: controller.resultRx.value, feeUI: controller
                              .fee.value.feeSumUI, priceEvent: controller.priceEvent.value));
                    },
                    child: const Text(
                      '보내기',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomSheetWidget(
      {required double height, required String amount, required String feeUI, required PriceEvent? priceEvent}) {
    priceEvent!;
    return Column(
      children: <Widget>[
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 20),
                  child: const Text(
                    '코인을 송금하시겠습니까?',
                    style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      margin: const EdgeInsets.only(left: 12, right: 6),
                      width: 36,
                      height: 36,
                      child: Image.network(priceEvent.itemModel.tokenInfo.logoUrl),
                    ),
                    Text(
                      '$amount ${priceEvent.itemModel.tokenInfo.symbol}',
                      style: const TextStyle(fontSize: 26),
                    ),
                  ],
                ),
                Container(
                  margin: const EdgeInsets.only(top: 20),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 239, 239, 239),
                      borderRadius: BorderRadius.circular(15.0)),
                  child: Text(
                    priceEvent.sendModel.favoritesName.isEmpty ? '주소 : ${priceEvent.sendModel
                        .publicKey}' : '받는 사람 : ${priceEvent.sendModel.favoritesName}',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      const Text(
                        '수량',
                        style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                      ),
                      Text(
                        '$amount ${priceEvent.itemModel.tokenInfo.symbol}',
                        style: const TextStyle(
                            fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      const Text(
                        '예상 수수료',
                        style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                      ),
                      Text(
                        feeUI,
                        style: const TextStyle(
                            fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                      ),
                    ],
                  ),
                ),
                Container(margin: const EdgeInsets.symmetric(vertical: 20), child: const Divider()),
                Container(
                  margin: const EdgeInsets.only(left: 20, right: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      const Text(
                        '총 출금액',
                        style: TextStyle(fontSize: 16),
                      ),
                      Text(
                        '${double.parse(priceEvent.itemModel.priceUI) +
                            double.parse(feeUI) } ${priceEvent.itemModel.tokenInfo.symbol}',
                        style: const TextStyle(
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 20, right: 20, top: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      const SizedBox(),
                      Text(
                        '≈ ₩ ${priceEvent.itemModel.priceUI}',
                        style: const TextStyle(
                            fontSize: 14, color: Color.fromARGB(255, 123, 123, 123)),
                      ),
                    ],
                  ),
                ),
                Container(
                    margin: const EdgeInsets.only(left: 20, right: 20),
                    child: const Text(
                      '· 송금이 완료되면 취소할 수 없습니다.\n· 위 자산을 지원하지 않는 서비스로 보내거나, 클레이튼 외 다른 플랫폼     주소로 보낼 시 자산을 복구할 수 없습니다. (변경 필요)',
                      style: TextStyle(fontSize: 12, color: Color.fromARGB(255, 163, 163, 163)),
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

                        },
                        child: const Text(
                          '초기화',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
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
                        ))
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
