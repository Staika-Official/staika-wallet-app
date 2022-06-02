import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/pages/coin/wallet/list/wallet_list_view.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/02
///Time: 6:41 오후
class WalletDetailView extends StatelessWidget {
  const WalletDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 100,
                    decoration: const BoxDecoration(
                        color: Colors.amberAccent, shape: BoxShape.circle),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Text('Staika', style: TextStyle(fontSize: 20)),
                  const Text('1 STIK = \$1.00 I 0.003%'),
                  const Text('5/20 16:40(CoinMarketCap)'),
                  const SizedBox(
                    height: 20,
                  ),
                  const Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(left: 20),
                        child: Text('100STIK', style: TextStyle(fontSize: 40)),
                      )),
                  Container(
                    margin: const EdgeInsets.only(left: 10, right: 10),
                    child: const SizedBox(
                      child: Divider(
                        thickness: 2.0,
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 10, right: 10, top: 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('W150,000',style: TextStyle(fontSize: 20),),
                        ElevatedButton(
                          onPressed: () {
                            Get.to(() => WalletHistoryList());
                          },
                          child: Text('거래 내역'),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          Expanded(
              flex: 1,
              child: Container(
                margin: const EdgeInsets.only(bottom: 50, left: 20, right: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      flex: 1,
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Text('받기'),
                      ),
                    ),
                    const SizedBox(
                      width: 40,
                    ),
                    Expanded(
                      flex: 1,
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Text('보내기'),
                      ),
                    ),
                  ],
                ),
              ))
        ],
      ),
    );
  }
}