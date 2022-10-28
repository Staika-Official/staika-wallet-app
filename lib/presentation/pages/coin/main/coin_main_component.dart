import 'package:animate_do/animate_do.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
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
                          backgroundColor: Colors.white,
                          foregroundImage: logic.user.value.profileImageUrl.isNotEmpty
                              ? CachedNetworkImageProvider(
                                  logic.user.value.profileImageUrl,
                                )
                              : const AssetImage(
                                  'assets/images/img_default_friends.png',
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
                    logic.user.value.nickname == '' || logic.user.value.nickname == logic.user.value.email ? '사용자' : logic.user.value.nickname,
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
                        '${logic.currencyString.value} ${logic.currentSumPriceUI}',
                        style: const TextStyle(fontSize: 26),
                      ),
                      const SizedBox(
                        width: 12,
                      ),
                    ],
                  );
                }),
                const SizedBox(
                  height: 21,
                ),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  height: 22,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 9),
                    child: GestureDetector(
                      onTap: () {
                        logic.setSwitchValue(!logic.isKRW.value);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Spin(
                            spins: 0.5,
                            duration: const Duration(milliseconds: 500),
                            animate: false,
                            manualTrigger: true,
                            controller: (con) {
                              logic.switchAnimation.value = con;
                            },
                            child: SizedBox(
                              height: 14,
                              child: Image.asset('assets/images/ic_switch.png'),
                            ),
                          ),
                          Obx(() {
                            return Container(
                              margin: const EdgeInsets.only(left: 3),
                              child: Text(
                                logic.isKRW.value ? 'KRW' : 'USD',
                                textAlign: TextAlign.end,
                                style: const TextStyle(fontSize: 12, color: Color.fromARGB(255, 165, 165, 165), fontWeight: FontWeight.w500),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 12,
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
    final int index = controller.walletModelItems.value.itemList.indexOf(item);
    return FadeInUp(
      delay: Duration(milliseconds: 250 * (index + 1)),
      // opacity: controller.startAnimation.value ? 1.0 : 0.0,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.1), offset: Offset(0, 4), blurRadius: 12),
          ],
        ),
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 12),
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
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: controller.logoUrl.value.isNotEmpty && controller.logoUrl.value.startsWith('http') ?CachedNetworkImage(
                              imageUrl: controller.logoUrl.value,
                              placeholder: (context, url) => const CircularProgressIndicator(),
                              errorWidget: (context, url, error) => const Icon(Icons.error),
                            ) : const SizedBox(),
                          ),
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
                        controller.isPriceInfo.value ?  Row(
                          children: [
                            Text(
                              controller.increaseValue.value,
                              style: TextStyle(fontSize: 12, color: controller.increaseColor.value),
                            ),
                          ],
                        ) : const Text('-', style: TextStyle(fontSize: 10, color: Color.fromARGB(255, 165, 165, 165))),
                      ],
                    ),
                  ],
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: AutoSizeText(
                             controller.amountUI.value,
                              maxLines: 1,
                              minFontSize: 8,
                              textAlign: TextAlign.end,
                              style: const TextStyle(fontSize: 20),
                            ),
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
                ),
              ],
            ),
          ),
          onTap: () {
            controller.next(item);
          },
        ),
      ),
    );
  }
}
