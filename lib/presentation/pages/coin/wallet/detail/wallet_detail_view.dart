import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/presentation/pages/coin/certificate/certificate_view.dart';
import 'package:staika_app/presentation/pages/coin/main/coin_main_componet_controller.dart';
import 'package:staika_app/presentation/pages/coin/wallet/list/wallet_list_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/recive/wallet_receive_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/02
/// Time: 6:41 오후
class WalletDetailView extends StatelessWidget {


  const WalletDetailView({Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    CoinComponentController controller = Get.find<CoinComponentController>();
    final WalletModel walletModel = controller.getSelectModel();
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            toolbarHeight: 44,
            floating: false,
            pinned: true,
            shadowColor: Colors.transparent,
            iconTheme: const IconThemeData(color: Colors.black),
            backgroundColor: const Color.fromARGB(1, 240, 240, 240),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 5),
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(walletModel.nameIcon)
                    )
                  ),
                ),
                Text(
                  walletModel.name,
                  style: const TextStyle(fontSize: 18, color: Colors.black),
                ),
              ],
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '1 ${walletModel.unit}',
                            style: const TextStyle(
                                fontSize: 14,
                                color: Color.fromARGB(255, 142, 142, 142)),
                          ),
                          Text(
                            '≈ ₩${walletModel.currentExchange}',
                            style: const TextStyle(
                                fontSize: 14,
                                color: Color.fromARGB(255, 142, 142, 142)),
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
                      const SizedBox(
                        height: 22,
                      ),
                      Text('${walletModel.price} ${walletModel.unit}',
                          style: const TextStyle(
                              fontSize: 30, color: Colors.black)),
                      Text(
                        '≈ ₩${walletModel.exchange}',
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
                                  primary:
                                      const Color.fromARGB(255, 240, 240, 240),
                                ),
                                onPressed: () {
                                  Get.to(() =>  WalletReceive());
                                },
                                child: const Text(
                                  '받기',
                                  style: TextStyle(
                                       color: Colors.black),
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
                      // Container(
                      //   margin: const EdgeInsets.only(left: 10, right: 10, top: 5),
                      //   child: Row(
                      //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //     crossAxisAlignment: CrossAxisAlignment.start,
                      //     children: [
                      //       ElevatedButton(
                      //         onPressed: () {
                      //           Get.to(() => WalletHistoryList());
                      //         },
                      //         child: Text('거래 내역'),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                    ],
                  )
                ],
              ),
              titlePadding: const EdgeInsets.only(top: 10),
            ),
          ),

          SliverPersistentHeader(
            pinned: true,
            delegate: HeaderDelegate(),
          ),

          SliverFixedExtentList(
              delegate: SliverChildBuilderDelegate(
                childCount: 20,
                (context, index) => Container(
                  height: 100,
                  child: const ListTile(
                    title: Text('text'),
                  ),
                ),
              ),
              itemExtent: 50),
          //       SliverList(
          //         delegate: SliverChildBuilderDelegate(
          //           childCount: 20,
          //           (context, index) => Container(
          // height: 40,
          //             child: ListTile(
          //               title: Text('text'),
          //             ),
          //           ),
          //         ),
          //       ),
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
      child:  Text(
        'headerTitle',
        style:  TextStyle(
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
