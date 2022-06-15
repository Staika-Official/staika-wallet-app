import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/presentation/common/staika_app_bar.dart';
import 'package:staika_app/presentation/pages/coin/main/coin_main_componet_controller.dart';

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

    return Scaffold(
      appBar: StaikaAppBar(
        title: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '1 ${walletModel.unit}',
                  style: const TextStyle(
                      fontSize: 14, color: Color.fromARGB(255, 142, 142, 142)),
                ),
                Text(
                  ' ≈ ₩ ${walletModel.currentExchange}',
                  style: const TextStyle(
                      fontSize: 14, color: Color.fromARGB(255, 142, 142, 142)),
                ),
                Text(
                  ' ${walletModel.isUp ? '+' : '-'}${walletModel.stateRate}%${walletModel.isUp ? '▲' : '▼'}',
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
      body: Padding(
        padding: const EdgeInsets.all(20.0),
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
                    '≈ ₩ ${walletModel.currentExchange}',
                    style: const TextStyle(
                        fontSize: 16, color: Color.fromARGB(255, 142, 142, 142)),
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
                        border: Border.all(color: const Color.fromARGB(255, 225, 230, 235))),
                    child: Row(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(left: 12),
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage(walletModel.nameIcon))),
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
                                Text(walletModel.exchange),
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
                        GestureDetector(
                          onTap: (){
                            print('sdf');
                          },
                          child: Container(
                            margin: const EdgeInsets.only(top: 10),
                            padding: const EdgeInsets.only(left: 20,top: 10,bottom: 10,right: 20),
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 239, 239, 239),
                                borderRadius: BorderRadius.circular(10.0)),
                            child: const Text('25%'),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 10),
                          padding: const EdgeInsets.only(left: 20,top: 10,bottom: 10,right: 20),
                          decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 239, 239, 239),
                              borderRadius: BorderRadius.circular(10.0)),
                          child: const Text('50%'),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 10),
                          padding: const EdgeInsets.only(left: 20,top: 10,bottom: 10,right: 20),
                          decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 239, 239, 239),
                              borderRadius: BorderRadius.circular(10.0)),
                          child: const Text('70%'),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 10),
                          padding: const EdgeInsets.only(left: 20,top: 10,bottom: 10,right: 20),
                          decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 239, 239, 239),
                              borderRadius: BorderRadius.circular(10.0)),
                          child: const Text('100%'),
                        ),
                      ],
                    ),
                  ],
                ))
          ],
        ),
      ),
    );
  }
}
