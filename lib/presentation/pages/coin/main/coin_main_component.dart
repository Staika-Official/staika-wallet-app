import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/presentation/components/mixin/base_view_mixin.dart';
import 'package:staika_app/presentation/manager/coin/main/coin_main_componet_controller.dart';
import 'package:staika_app/presentation/pages/coin/wallet/detail/wallet_detail_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/02
/// Time: 6:24 오후
class CoinComponent extends StatelessWidget with BaseViewMixin {
  final logic = Get.put(CoinComponentController());

  CoinComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Stack(
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 24),
                  height: 70,
                  width: 70,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                        begin: Alignment.topLeft, colors: [Color(0xffff960b), Color(0xffffc90b)]),
                    borderRadius: BorderRadius.all(Radius.circular(70 / 2)),
                  ),
                  child: Container(
                    margin: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  ),
                ),
                Obx(() {
                  return Container(
                    margin: const EdgeInsets.only(top: 29, left: 5),
                    height: 60,
                    width: 60,
                    alignment: Alignment.topCenter,
                    child: logic.memberInfo.value!.profileImageUrl.toString().isNotEmpty
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(60 / 2),
                            child: Image.network(logic.memberInfo.value!.profileImageUrl,
                                height: 60, fit: BoxFit.cover))
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(60 / 2),
                            child: const Image(
                              image: AssetImage('assets/images/coin_main_profile.png'),
                              fit: BoxFit.fill,
                            ),
                          ),
                  );
                }),
              ],
            ),
            const SizedBox(
              height: 8,
            ),
            Text(
              logic.memberInfo.value!.nickname,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(
              height: 11,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "",
                  style: const TextStyle(fontSize: 26),
                ),
                Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(left: 4),
                  height: 23,
                  width: 23,
                  decoration: BoxDecoration(
                      border: Border.all(color: const Color.fromRGBO(226, 226, 226, 1)),
                      shape: BoxShape.circle),
                  child: const Text('?'),
                ),
              ],
            ),
            const SizedBox(
              height: 29,
            ),
            Column(
              children: <Widget>[
                ...logic.getWallets().map((e) => _getWalletItemWidget(e)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _getWalletItemWidget(WalletModel item) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      margin: const EdgeInsets.only(left: 15, right: 15, bottom: 12),
      child: ListTile(
        title: SizedBox(
          height: 90,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Stack(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 11),
                        width: 36,
                        child: Image.network(item.tokenInfo.logoURI),
                      ),
                      SizedBox(
                        width: 36,
                        child: Container(
                            margin: const EdgeInsets.only(left: 20),
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: item.isUp ? Colors.red : Colors.transparent,
                              shape: BoxShape.circle,
                            )),
                      ),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.tokenInfo.name,
                        style: const TextStyle(fontSize: 16),
                      ),
                      Visibility(
                        visible: item.priceInfo.price != 0,
                        child: Row(
                          children: [
                            Text(
                              '≈ ₩${item.priceInfo.price}',
                              style: const TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                            Text(
                              ' ${item.isUp ? '+' : '-'}${item.priceInfo.percentChange1h}%${item.isUp ? '▲' : '▼'}',
                              style: TextStyle(
                                  fontSize: 12, color: item.isUp ? Colors.red : Colors.blue),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        item.balance.uiAmountString,
                        style: const TextStyle(fontSize: 20),
                      ),
                      const SizedBox(
                        width: 2,
                      ),
                      Text(item.balance.tokenInfo.symbol, style: const TextStyle(fontSize: 14)),
                    ],
                  ),
                  Text('₩ ${item.priceInfo.price}',
                      style: const TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              ),
            ],
          ),
        ),
        onTap: () {
          CoinComponentController controller = Get.find<CoinComponentController>();
          controller.selectModelItem(item);
          Get.to(() => WalletDetailView());
        },
      ),
    );
  }
}
