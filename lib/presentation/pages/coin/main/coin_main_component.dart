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
      backgroundColor: const Color(0xfff6f7f7),
      body: RefreshIndicator(
        onRefresh: logic.getWallets,
        child: SizedBox(
          height: double.infinity,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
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
                          begin: Alignment.topLeft,
                          colors: [
                            Color(0xffff960b),
                            Color(0xffffc90b),
                          ],
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(70 / 2)),
                      ),
                      child: Container(
                        margin: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Obx(() {
                      return Container(
                        margin: const EdgeInsets.only(top: 29, left: 5),
                        height: 60,
                        width: 60,
                        alignment: Alignment.topCenter,
                        child: CircleAvatar(
                          radius: 35,
                          backgroundImage: logic.user.value.profileImageUrl.isNotEmpty
                              ? NetworkImage(
                                  logic.user.value.profileImageUrl,
                                )
                              : const AssetImage(
                                  'assets/images/coin_main_profile.png',
                                ) as ImageProvider,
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
                    logic.user.value.nickname,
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
                      const SizedBox(
                        width: 12,
                      ),
                      InkWell(
                        onTap: () {
                          logic.setSwitchValue(!logic.isKRW.value);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 217, 217, 217),
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 30,
                                height: 22,
                                decoration: BoxDecoration(
                                  color: !logic.isKRW.value ? Colors.transparent : const Color.fromARGB(255, 255, 160, 160),
                                  borderRadius: BorderRadius.circular(30.0),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 5),
                                  child: Text(
                                    logic.isKRW.value ? '' : 'USD',
                                    style: const TextStyle(fontSize: 10, color: Colors.black),
                                    textAlign: TextAlign.end,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Container(
                                width: 30,
                                height: 22,
                                decoration: BoxDecoration(
                                  color: !logic.isKRW.value ? const Color.fromARGB(255, 255, 160, 160) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(30.0),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 5),
                                  child: Text(
                                    logic.isKRW.value ? 'KRW' : '',
                                    style: const TextStyle(fontSize: 10, color: Colors.black),
                                    textAlign: TextAlign.left,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }),
                const SizedBox(
                  height: 29,
                ),
                Obx(() {
                  return Column(
                    children: <Widget>[
                      ...logic.walletModelItems.value.itemList.map((e) => _getWalletItemWidget(logic, e)),
                    ],
                  );
                }),
              ],
            ),
          ),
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
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Stack(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 11),
                        width: 36,
                        child: ClipRRect(borderRadius: BorderRadius.circular(20), child: Image.network(controller.logoUrl.value)),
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
                                color: item.isNew ? Colors.red : Colors.transparent,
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
                              controller.increaseValue.value,
                              style: TextStyle(fontSize: 12, color: controller.increaseColor.value),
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
                  Text(controller.priceUI.value, style: const TextStyle(fontSize: 10, color: Colors.grey)),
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
