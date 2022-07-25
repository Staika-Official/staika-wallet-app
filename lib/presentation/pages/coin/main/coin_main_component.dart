import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/presentation/components/mixin/base_view_mixin.dart';
import 'package:staika_app/presentation/manager/coin/main/coin_main_component_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/02
/// Time: 6:24 오후
class CoinComponent extends StatelessWidget with BaseViewMixin {
  final logic = Get.put(CoinComponentController());

  CoinComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    baseViewMixinInit(context, logic);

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
                    child: logic.memberInfo.value.profileImageUrl
                        .toString()
                        .isNotEmpty
                        ? ClipRRect(
                        borderRadius: BorderRadius.circular(60 / 2), child: Image.network(logic
                        .memberInfo.value.profileImageUrl, height: 60, fit: BoxFit.cover))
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
            Obx(() {
              return Text(
                logic.displayNickname.value,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              );
            }),
            const SizedBox(
              height: 11,
            ),
            Obx(() {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${logic.currentSumPriceUI} ${logic.currencyStringUI.value}',
                    style: const TextStyle(fontSize: 26),
                  ),
                  Switch(value: logic.isKRW.value, onChanged: (value) {
                    logic.setWitchValue(value);
                  },),
                ],
              );
            }),
            const SizedBox(
              height: 29,
            ),
            Obx(() {
              return Column(
                children: <Widget>[
                  ...logic.walletModelItems.value.itemList.map((e) =>
                      _getWalletItemWidget(logic, e))
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _getWalletItemWidget(CoinComponentController controller, WalletItemModel item) {
    controller.setWalletItemModel(item);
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
                        child: ClipRRect(
                            borderRadius: BorderRadius.circular(20), child: Image.network(controller.logoUrl.value)),
                      ),
                      Visibility(
                        visible: item.isNew,
                        child: SizedBox(
                          width: 36,
                          child: Container(
                              margin: const EdgeInsets.only(left: 20),
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: item.isNew
                                    ? Colors.red
                                    : Colors.transparent,
                                shape: BoxShape.circle,
                              )),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.tokenName.value,
                        style: const TextStyle(fontSize: 16),
                      ),
                      Visibility(
                        visible: controller.isPriceInfo.value,
                        child: Row(
                          children: [
                            Text(
                              controller.onePriceUI.value,
                              style: const TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                            Text(
                              controller.increaseValue.value,
                              style: TextStyle(fontSize: 12,
                                  color: controller.increaseColor.value),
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
                      Text(item.tokenInfo.symbol, style: const TextStyle(fontSize: 14)),
                    ],
                  ),
                  Text(controller.priceUI.value,
                      style: const TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              ),
            ],
          ),
        ),
        onTap: () {
          controller.next(item);
        },
      ),
    );
  }
}
