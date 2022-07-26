import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/mixin/certificate_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/detail/wallet_detail_list_controller.dart';
import 'package:staika_app/presentation/components/basic_webview.dart';
import 'package:staika_app/presentation/pages/coin/wallet/recive/wallet_receive_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/02
/// Time: 6:41 오후
class WalletDetailView extends BaseViewWidget<WalletDetailListController> with CertificateMixIn {
  WalletDetailView({Key? key})
      : super(key: key, controller: WalletDetailListController(), useDefaultContainer: false);

  @override
  Widget buildChildWidget(WalletDetailListController? controller) {
    controller!;
    return Scaffold(
      body: Obx(() {
        return CustomScrollView(
          slivers: <Widget>[
            SliverAppBar(
              expandedHeight: 260,
              toolbarHeight: 44,
              floating: false,
              pinned: true,
              backgroundColor: Colors.white,
              automaticallyImplyLeading: false,
              elevation: 0,
              titleSpacing: 0,
              title: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: InkWell(
                        key: const Key(TestNameKey.backButton),
                        borderRadius: BorderRadius.circular(24),
                        onTap: () => Get.back(),
                        child: SvgPicture.asset(
                          fit: BoxFit.fitWidth,
                          'assets/images/icons/icon_chevron_left_black.svg',
                        ),
                      ),
                    ),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(right: 5),
                            width: 20,
                            height: 20,
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Image.network(
                                    controller.walletItem.value.tokenInfo.logoUrl)),
                          ),
                          Text(
                            controller.walletItem.value.tokenInfo.name,
                            style: const TextStyle(fontSize: 18, color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              flexibleSpace: FlexibleSpaceBar(
                centerTitle: true,
                background: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '1 ${controller.walletItem.value.tokenInfo.symbol}',
                          style: const TextStyle(
                              fontSize: 14, color: Color.fromARGB(255, 142, 142, 142)),
                        ),
                        Text(
                          '≈ ₩${controller.walletItem.value.priceInfo.priceUI}',
                          style: const TextStyle(
                              fontSize: 14, color: Color.fromARGB(255, 142, 142, 142)),
                        ),
                        Text(
                          ' ${controller.walletItem.value.isUp
                              ? "+${controller.walletItem.value.priceInfo.percentChange1hUI}"
                              : controller.walletItem.value.priceInfo
                              .percentChange1hUI}%${controller.walletItem.value.isUp
                              ? '▲' : '▼'}',
                          style: TextStyle(
                              fontSize: 14,
                              color: controller.walletItem.value.isUp
                                  ? const Color.fromARGB(255, 232, 0, 0)
                                  : Colors.blueAccent),
                        )
                      ],
                    ),
                     Text('${controller.walletItem.value.priceInfo.marketCapDateTimeUI} (CoinMarketCap)',
                        style: const TextStyle(fontSize: 10, color: Colors.grey)),
                    const SizedBox(
                      height: 22,
                    ),
                    Text('${controller.walletItem.value.balance.uiAmountString} ${controller
                        .walletItem.value.tokenInfo.symbol}',
                        style: const TextStyle(fontSize: 30, color: Colors.black)),
                    Text(
                      '≈ ₩${controller.walletItem.value.priceUI}',
                      style: const TextStyle(fontSize: 16, color: Color.fromARGB(255, 123, 123,
                          123)),
                    ),
                    const SizedBox(
                      height: 25,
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
                                minimumSize: const Size(133, 55),
                                primary: const Color.fromARGB(255, 240, 240, 240),
                              ),
                              onPressed: () {
                                Get.to(() => WalletReceive());
                              },
                              child: const Text(
                                '받기',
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
                                  minimumSize: const Size(133, 55),
                                  primary: Colors.black,
                                ),
                                onPressed: () {
                                  controller.isCertifiedCheck((isCertified) {
                                    if(isCertified){
                                      Get.toNamed(Routes.coinSend);
                                      return;
                                    }
                                    showBottom(
                                        height: getContext().size!.height * 0.5,
                                        contentsWidget: certificateBottomWidget());
                                  },);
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
                    const SizedBox(
                      height: 10,
                    ),
                    const SizedBox(
                      child: Divider(
                        thickness: 8.0,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Obx(() {
              return SliverFixedExtentList(
                  delegate: SliverChildBuilderDelegate(
                    childCount: controller.list.length,
                        (context, index) =>
                        GestureDetector(
                          onTap: (){
                            Get.toNamed(Routes.webView, arguments: {'url': controller.list[index].solscanUrl});
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(
                                height: 20,
                              ),
                              Row(
                                children: [
                                  const SizedBox(
                                    width: 20,
                                  ),
                                  Image.asset(
                                    controller.list[index].type == 'IN'
                                        ? 'assets/images/wallet_detail_list_send.png'
                                        : 'assets/images/wallet_detail_list_recive.png',
                                    width: 18,
                                    height: 18,
                                  ),
                                  const SizedBox(
                                    width: 6,
                                  ),
                                  Text(controller.list[index].type == 'IN'
                                      ? '보내기'
                                      : '받기'),
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      margin: const EdgeInsets.only(right: 20),
                                      child: Text(
                                        controller.list[index].amount.uiAmountString,
                                        textAlign: TextAlign.end,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  const SizedBox(
                                    width: 46,
                                  ),
                                  Text(
                                    controller.list[index].timestamp,
                                    style: const TextStyle(
                                        color: Color.fromARGB(255, 165, 165, 165),
                                        fontSize: 12),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: [
                                  const SizedBox(
                                    width: 46,
                                  ),
                                  Text(
                                    controller.list[index].source.owner.nickname,
                                    style: const TextStyle(
                                        color: Color.fromARGB(255, 165, 165, 165),
                                        fontSize: 12),
                                  ),
                                  Container(
                                    height: 4,
                                    width: 4,
                                    margin: const EdgeInsets.only(left: 6, right: 6),
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      borderRadius: BorderRadius.circular(25.0),
                                    ),
                                  ),
                                  Text(
                                    controller.list[index].source.owner.publicKey,
                                    style: const TextStyle(
                                        color: Color.fromARGB(255, 165, 165, 165),
                                        fontSize: 12),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: const [
                                  Expanded(
                                      child: Text('자세히보기',
                                          style: TextStyle(
                                              color:
                                              Color.fromARGB(255, 207, 207, 207),
                                              fontSize: 12),
                                          textAlign: TextAlign.end)),
                                  SizedBox(
                                    width: 20,
                                  )
                                ],
                              ),
                              const Divider(),
                            ],
                          ),
                        ),
                  ),
                  itemExtent: 116);
            }),
          ],
        );
      }),
    );
  }
}
