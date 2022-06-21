import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/presentation/components/default_container.dart';
import 'package:staika_app/presentation/manager/coin/main/coin_main_componet_controller.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_price_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 6:56 오후
class SendPriceView extends StatelessWidget {
  SendPriceView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final CoinComponentController controller =
        Get.find<CoinComponentController>();
    final WalletModel walletModel = controller.getSelectModel();
    var logic = Get.put(SendPriceController());
    return DefaultContainer(
      titleChild: Expanded(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '1 ${walletModel.tokenInfo.symbol}',
                  style: const TextStyle(
                      fontSize: 14, color: Color.fromARGB(255, 142, 142, 142)),
                ),
                Text(
                  ' ≈ ₩ ${walletModel.priceInfo.price}',
                  style: const TextStyle(
                      fontSize: 14, color: Color.fromARGB(255, 142, 142, 142)),
                ),
                Text(
                  ' ${walletModel.isUp ? '+' : '-'}${walletModel.priceInfo.percentChange1h}%${walletModel.isUp ? '▲' : '▼'}',
                  style: TextStyle(
                      fontSize: 14,
                      color: walletModel.isUp
                          ? const Color.fromARGB(255, 232, 0, 0)
                          : Colors.blueAccent),
                )
              ],
            ),
            const Text('5/20 15:40(CoinMarketCap)',
                style: TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text('0',
                      style: TextStyle(fontSize: 30, color: Colors.black)),
                  Text(
                    '≈ ₩ ${walletModel.priceInfo.price}',
                    style: const TextStyle(
                        fontSize: 16,
                        color: Color.fromARGB(255, 142, 142, 142)),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 239, 239, 239),
                        borderRadius: BorderRadius.circular(15.0)),
                    child: const Text('전송 가능 수량 : 320.124'),
                  ),
                  const SizedBox(
                    height: 25,
                  ),
                  Container(
                    height: 50,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15.0),
                        border: Border.all(
                            color: const Color.fromARGB(255, 225, 230, 235))),
                    child: Row(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(left: 12),
                          width: 36,
                          height: 36,
                          child: Image.network(walletModel.tokenInfo.logoURI),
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
                                Text('${walletModel.priceInfo.price}'),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      PercentButton(
                        percentText: '25%',
                        onClick: () {},
                      ),
                      PercentButton(
                        percentText: '50%',
                        onClick: () {},
                      ),
                      PercentButton(
                        percentText: '75%',
                        onClick: () {},
                      ),
                      PercentButton(
                        percentText: '100%',
                        onClick: () {},
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Row(
                    children: [
                      NumberButton(
                        numberText: '1',
                        onClick: () {},
                      ),
                      NumberButton(
                        numberText: '2',
                        onClick: () {},
                      ),
                      NumberButton(
                        numberText: '3',
                        onClick: () {},
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      NumberButton(
                        numberText: '4',
                        onClick: () {},
                      ),
                      NumberButton(
                        numberText: '5',
                        onClick: () {},
                      ),
                      NumberButton(
                        numberText: '6',
                        onClick: () {},
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      NumberButton(
                        numberText: '7',
                        onClick: () {},
                      ),
                      NumberButton(
                        numberText: '8',
                        onClick: () {},
                      ),
                      NumberButton(
                        numberText: '9',
                        onClick: () {},
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      NumberButton(
                        numberText: '.',
                        onClick: () {},
                      ),
                      NumberButton(
                        numberText: '0',
                        onClick: () {},
                      ),
                      NumberButton(
                        numberText: '<-',
                        onClick: () {},
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 7,
                  ),
                  Container(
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
                            onPressed: () {},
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
                              Get.bottomSheet(
                                Container(
                                  height: context.size!.height * 0.75,
                                  decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      topRight: Radius.circular(10)
                                    ),
                                    color: Colors.white
                                  ),
                                  child: Column(children: <Widget>[
                                    Text('코인을 송금하시겠습니까?',style: TextStyle(fontSize: 16,color: Color.fromARGB(255, 123, 123, 123)),),
                                    Container(
                                      margin: const EdgeInsets.only(left: 12),
                                      width: 36,
                                      height: 36,
                                      child: Image.network(walletModel.tokenInfo.logoURI),
                                    ),
                                    ],
                                  ),

                                ),
                                isScrollControlled: true,
                                
                              );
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
            )
          ],
        ),
      ),
    );
  }
}

class NumberButton extends StatelessWidget {
  final String numberText;
  final GestureTapCallback onClick;

  const NumberButton(
      {Key? key, required this.numberText, required this.onClick})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Container(
        padding: const EdgeInsets.only(right: 5, bottom: 7),
        child: Ink(
          height: 50,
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

  const PercentButton(
      {Key? key, required this.percentText, required this.onClick})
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
