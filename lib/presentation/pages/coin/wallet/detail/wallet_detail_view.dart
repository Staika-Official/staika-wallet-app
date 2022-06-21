import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/presentation/manager/coin/wallet/detail/wallet_detail_list_controller.dart';
import 'package:staika_app/presentation/pages/coin/certificate/certificate_view.dart';
import 'package:staika_app/presentation/manager/coin/main/coin_main_componet_controller.dart';
import 'package:staika_app/presentation/pages/coin/wallet/recive/wallet_receive_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/02
/// Time: 6:41 오후
class WalletDetailView extends StatelessWidget {
  const WalletDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    CoinComponentController controller = Get.find<CoinComponentController>();
    final WalletModel walletModel = controller.getSelectModel();
    var logic = Get.put(WalletDetailListController());

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            expandedHeight: 260,
            toolbarHeight: 44,
            floating: false,
            pinned: true,
            shadowColor: Colors.transparent,
            iconTheme: const IconThemeData(color: Colors.black),
            backgroundColor: const Color.fromARGB(1, 240, 240, 240),
            titleSpacing: -30,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 5),
                  width: 20,
                  height: 20,
                  child: Image.network(walletModel.tokenInfo.logoURI),
                ),
                Text(
                  walletModel.tokenInfo.name,
                  style: const TextStyle(fontSize: 18, color: Colors.black),
                ),
              ],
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
                        '1 ${walletModel.tokenInfo.symbol}',
                        style: const TextStyle(
                            fontSize: 14,
                            color: Color.fromARGB(255, 142, 142, 142)),
                      ),
                      Text(
                        '≈ ₩${walletModel.priceInfo.price}',
                        style: const TextStyle(
                            fontSize: 14,
                            color: Color.fromARGB(255, 142, 142, 142)),
                      ),
                      Text(
                        ' ${true ? '+' : '-'}${walletModel.priceInfo.percentChange1h}%${walletModel.isUp ? '▲' : '▼'}',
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
                  const SizedBox(
                    height: 22,
                  ),
                  Text('${walletModel.priceInfo.price} ${walletModel.tokenInfo.symbol}',
                      style:
                          const TextStyle(fontSize: 30, color: Colors.black)),
                  Text(
                    '≈ ₩${walletModel.priceInfo.price}',
                    style: const TextStyle(
                        fontSize: 16,
                        color: Color.fromARGB(255, 123, 123, 123)),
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
                              Get.to(() => const CertificateView());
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

          // SliverPersistentHeader(
          //   pinned: true,
          //   delegate: HeaderDelegate(),
          // ),

          Obx(() {
            return SliverFixedExtentList(
                delegate: SliverChildBuilderDelegate(
                  childCount: logic.list.length,
                  (context, index) => Column(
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
                            logic.list[index].type == 'IN'
                                ? 'assets/images/wallet_detail_list_send.png'
                                : 'assets/images/wallet_detail_list_recive.png',
                            width: 18,
                            height: 18,
                          ),
                          const SizedBox(
                            width: 6,
                          ),
                          Text(logic.list[index].type == 'IN' ? '보내기' : '받기'),
                          Expanded(
                            flex: 1,
                            child: Container(
                              margin: const EdgeInsets.only(right: 20),
                              child: Text(
                                logic.list[index].amount.uiAmountString,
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
                            logic.list[index].timestamp,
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
                            logic.list[index].source.owner.memberName,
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
                            logic.list[index].source.owner.address,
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
                              flex: 1,
                              child: Text('자세히보기',
                                  style: TextStyle(
                                      color: Color.fromARGB(255, 207, 207, 207),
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
                itemExtent: 116);
          }),
        ],
      ),
    );
  }
}

class HeaderDelegate extends SliverPersistentHeaderDelegate {
  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return const Center(
      child: Text(
        'headerTitle',
        style: TextStyle(
          color: Colors.black,
          fontSize: 20,
        ),
      ),
    );
  }

  @override
  double get maxExtent => 48;

  @override
  double get minExtent => 48;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
