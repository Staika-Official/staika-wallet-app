import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/pages/coin/main/coin_main_component.dart';
import 'package:staika_app/presentation/pages/coin/main/coin_main_controller.dart';
import 'package:staika_app/presentation/manager/coin/main/coin_main_drawer_component.dart';
import 'package:staika_app/presentation/pages/event/event_main_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/02
/// Time: 6:17 오후

class CoinMainView extends StatelessWidget {
  CoinMainView({Key? key}) : super(key: key);
  final logic = Get.put(CoinMainController());

  @override
  Widget build(BuildContext context) {
    final ButtonStyle style = TextButton.styleFrom(primary: Theme.of(context).colorScheme.onPrimary);
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        key: logic.scaffoldKey,
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.black),
          backgroundColor: const Color.fromARGB(255, 240, 240, 240),
          shadowColor: Colors.transparent,
          leadingWidth: 100,
          leading: Container(
            margin: const EdgeInsets.only(left: 20),
            alignment: Alignment.centerLeft,
            child: const Image(
              image: AssetImage('assets/images/coin_main_top_title.png'),
              fit: BoxFit.fill,
            ),
          ),
          actions: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.only(right: 20),
                child: InkWell(
                  borderRadius: BorderRadius.circular(24),
                  child: SvgPicture.asset(
                    'assets/images/icons/icon_menu.svg',
                    width: 24,
                    height: 24,
                  ),
                  onTap: () => Get.toNamed(Routes.preferences),
                ),
              ),
            )
          ],
        ),
        // endDrawer: CoinMainDrawerComponent<CoinMainController>(drawer: logic),
        body: Column(
          children: [
            Container(
              height: 47,
              margin: const EdgeInsets.only(left: 20, right: 20),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(25.0),
              ),
              child: TabBar(
                indicatorColor: Colors.transparent,
                padding: const EdgeInsets.all(4),
                indicator: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25.0),
                ),
                labelColor: Colors.black,
                unselectedLabelColor: Colors.grey,
                labelStyle: const TextStyle(fontSize: 18),
                tabs: const [
                  Tab(
                    text: '코인',
                  ),
                  Tab(text: '이벤트'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  CoinComponent(),
                  EventMainView(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
