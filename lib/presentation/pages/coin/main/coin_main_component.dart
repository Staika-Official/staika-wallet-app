import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/presentation/pages/coin/main/coin_main_componet_controller.dart';
import 'package:staika_app/presentation/pages/coin/wallet/detail/wallet_detail_view.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/02
/// Time: 6:24 오후
class CoinComponent extends StatelessWidget {

  final logic = Get.put(CoinComponentController());

  CoinComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          Container(
            alignment: Alignment.centerRight,
            margin: EdgeInsets.only(right: 10, top: 20),
            child: ElevatedButton(key: Key('CertifiedButton'),onPressed: () {}, child: Text('본인인증')),
          ),
          Center(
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
                const Text('내지갑'),
                const SizedBox(
                  height: 20,
                ),
                const Text(
                  'W3,000,000',
                  style: TextStyle(fontSize: 30),
                )
              ],
            ),
          ),
          SizedBox(height: 20,),
          Expanded(
            child: ListView(
              children: <Widget>[
                ...logic.walletItems.map((e) => getWalletItemWidget(e)),
              ],
            ),
          )
        ],
      ),
    );
  }
  Widget getWalletItemWidget(WalletModel item){
    return ListTile(
      title: Container(
        height: 40,
        decoration: BoxDecoration(
            border: Border.all(color: Colors.black38)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(item.name),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('${item.price}${item.unit}'),
            ),
          ],
        ),
      ),
      onTap: () => {
        Get.to(() =>  WalletDetailView( walletModel: item,))
      },
    );
  }
}
