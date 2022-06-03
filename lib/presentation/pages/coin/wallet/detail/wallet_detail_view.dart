import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/presentation/pages/coin/wallet/list/wallet_list_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/02
/// Time: 6:41 오후
class WalletDetailView extends StatelessWidget {
  final WalletModel walletModel;

  const WalletDetailView({Key? key, required this.walletModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 20),
            height: 100,
            decoration: const BoxDecoration(
                color: Colors.amberAccent, shape: BoxShape.circle),
          ),
          const SizedBox(
            height: 10,
          ),
           Text(walletModel.name, style: TextStyle(fontSize: 20)),
           Text('1 ${walletModel.unit} = \$1.00 I 0.003%'),
          const Text('5/20 16:40(CoinMarketCap)'),
           Align(
              alignment: Alignment.center,
              child: Padding(
                padding: EdgeInsets.only(left: 20),
                child: Text('${walletModel.price} ${walletModel.unit}', style: TextStyle(fontSize: 30)),
              )),
          Text(
            'W150,000',
            style: TextStyle(fontSize: 20),
          ),
          Container(
            margin: const EdgeInsets.only(bottom: 10, left: 20, right: 20),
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
          ),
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
                ElevatedButton(
                  onPressed: () {
                    Get.to(() => WalletHistoryList());
                  },
                  child: Text('거래 내역'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
