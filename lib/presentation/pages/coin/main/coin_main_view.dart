import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/pages/coin/main/coin_main_component.dart';
import 'package:staika_app/presentation/pages/coin/main/coin_main_controller.dart';
import 'package:staika_app/presentation/pages/coin/main/coin_main_drawer_component.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/02
/// Time: 6:17 오후

class CoinMainView extends StatelessWidget {
   CoinMainView({Key? key}) : super(key: key);
  final logic = Get.put(CoinMainController());
  @override
  Widget build(BuildContext context) {
    final ButtonStyle style =
    TextButton.styleFrom(primary: Theme.of(context).colorScheme.onPrimary);
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        key: logic.scaffoldKey,
        appBar: AppBar(
          leading: TextButton(
            onPressed: () => {logic.openDrawer()},
            style: style,
            child: Text(key: Key('<-'),'<-'),
          ),
          title: const TabBar(
            tabs: [
              Tab(text: '코인'),
              Tab(text: '이벤트'),
            ],
          ),
        ),
        drawer: CoinMainDrawerComponent<CoinMainController>(drawer: logic),
        body:  TabBarView(
          children: [
            CoinComponent(),
            const Center(child: Text('2')),
          ],
        ),
      ),
    );
  }
}
