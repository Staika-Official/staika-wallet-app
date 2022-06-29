import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_price_controller.dart';
import 'package:staika_app/presentation/manager/common/get_service.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_password_confirm_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 6:56 오후
class SendPriceView extends BaseViewWidget<SendPriceController> {
  SendPriceView({Key? key}) : super(key: key, controller: SendPriceController());

  @override
  Widget setAppbarTitleChildWidget(SendPriceController? controller) {
    EventService coinController = Get.find<EventService>();
    final WalletModel walletModel = coinController.eventModel.event.model;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '1 ${walletModel.tokenInfo.symbol}',
              style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 142, 142, 142)),
            ),
            Text(
              ' ≈ ₩ ${walletModel.priceInfo.price}',
              style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 142, 142, 142)),
            ),
            Text(
              ' ${walletModel.isUp ? '+' : '-'}${walletModel.priceInfo
                  .percentChange1h}%${walletModel.isUp ? '▲' : '▼'}',
              style: TextStyle(
                  fontSize: 14,
                  color:
                  walletModel.isUp ? const Color.fromARGB(255, 232, 0, 0) : Colors.blueAccent),
            )
          ],
        ),
        const Text('5/20 15:40(CoinMarketCap)', style: TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }

  @override
  Widget buildChildWidget(SendPriceController? controller) {
    EventService coinController = Get.find<EventService>();
    final WalletModel walletModel = coinController.eventModel.event.model;
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('0', style: TextStyle(fontSize: 30, color: Colors.black)),
                Text(
                  '≈ ₩ ${walletModel.priceInfo.price}',
                  style: const TextStyle(fontSize: 16, color: Color.fromARGB(255, 142, 142, 142)),
                ),
                const SizedBox(
                  height: 15,
                ),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 251, 238, 218),
                      borderRadius: BorderRadius.circular(15.0)),
                  child: Text('전송 가능 수량 : ${controller!.maxValue}'),
                ),
              ],
            ),
          ),
          Container(
            height: 65,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.0),
                border: Border.all(color: const Color.fromARGB(255, 225, 230, 235))),
            child: Row(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(left: 12),
                      width: 30,
                      height: 30,
                      child: Image.network(walletModel.tokenInfo.logoURI),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(walletModel.tokenInfo.symbol,
                          style: const TextStyle(
                            color: Color.fromARGB(255, 142, 142, 142),
                          )),
                    ),
                  ],
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          '잔액',
                          style: TextStyle(
                            color: Color.fromARGB(255, 142, 142, 142),
                          ),
                        ),
                        Obx(() {
                          return Text('${controller.resultRx}');
                        }),
                        Text('수수료 | 1.0000${walletModel.tokenInfo.symbol}',
                            style: const TextStyle(
                              color: Color.fromARGB(255, 142, 142, 142),
                            )),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 15),
                  width: double.infinity,
                  height: 40,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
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
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          NumberButton(
                            numberText: '1',
                            onClick: () => controller.addStringNumber('1'),
                          ),
                          NumberButton(
                            numberText: '2',
                            onClick: () => controller.addStringNumber('3'),
                          ),
                          NumberButton(
                            numberText: '3',
                            onClick: () => controller.addStringNumber('3'),
                          ),
                        ],
                      ),
                      Row(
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
                      Row(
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
                      Row(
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
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 55,
            margin: const EdgeInsets.only(left: 15, right: 15),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  flex: 3,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(133, 45),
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
                      minimumSize: const Size(133, 45),
                      primary: Colors.black,
                    ),
                    onPressed: () {
                      var height = getContext().size!.height * 0.6;
                      showBottom(
                          height: height,
                          contentsWidget:
                          _bottomSheetWidget(height: height, walletModel: walletModel));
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

  Widget _bottomSheetWidget({required double height, required WalletModel walletModel}) {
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
                      child: Image.network(walletModel.tokenInfo.logoURI),
                    ),
                    Text(
                      '230 ${walletModel.tokenInfo.symbol}',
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
                  child: const Text(
                    '받는 사람 : 당근이 아빠',
                    style: TextStyle(fontSize: 16),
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
                        '23.1 ${walletModel.tokenInfo.symbol}',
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
                        '${walletModel.priceInfo.price} ${walletModel.tokenInfo.symbol}',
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
                        '23.1 ${walletModel.tokenInfo.symbol}',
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
                        '≈ ₩ ${walletModel.priceInfo.price}',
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
                            Get.back();
                            Get.to(() => SendPassWordConfirmView());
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
      flex: 1,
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
      margin: const EdgeInsets.only(top: 10),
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
