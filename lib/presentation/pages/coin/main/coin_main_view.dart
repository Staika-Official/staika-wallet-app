import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/pages/coin/main/coin_main_component.dart';
import 'package:staika_app/presentation/pages/event/event_main_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/02
/// Time: 6:17 오후

class CoinMainView extends StatelessWidget {
  const CoinMainView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      key: const Key(TestNameKey.tapView),
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.black),
          backgroundColor: const Color(0xfff6f7f7),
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
            Container(
              width: 44,
              height: 44,
              margin: const EdgeInsets.only(right: 16),
              child: InkWell(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(
                    'assets/images/icons/icon_menu.svg',
                    fit: BoxFit.contain,
                    width: 24,
                    height: 24,
                  ),
                ),
                onTap: () => Get.toNamed(Routes.preferences),
              ),
            )
          ],
        ),
        // endDrawer: CoinMainDrawerComponent<CoinMainController>(drawer: logic),
        body: Container(
          color: const Color(0xfff6f7f7),
          child: Column(
            children: [
              Container(
                height: 47,
                margin: const EdgeInsets.only(left: 20, right: 20),
                decoration: BoxDecoration(
                  color: const Color(0xffF0F0F0),
                  borderRadius: BorderRadius.circular(25.0),
                ),
                child: TabBar(
                  splashBorderRadius: BorderRadius.circular(25.0),
                  padding: const EdgeInsets.all(4),
                  indicator: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25.0),
                    boxShadow: const [
                      BoxShadow(
                        offset: Offset(1, 2),
                        blurRadius: 4,
                        spreadRadius: 0,
                        color: Color.fromRGBO(0, 0, 0, 0.05),
                      ),
                    ],
                  ),
                  dividerColor: Colors.transparent,
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: Colors.black,
                  unselectedLabelColor: const Color(0xffA5A5A5),
                  labelStyle: const TextStyle(fontSize: 18),
                  tabs: [
                    Tab(
                      child: Text(
                        Lang.current.main_tab_menu_coin,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          height: Platform.isAndroid ? 1 : 1.5,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
                    Tab(
                      child: Text(
                        Lang.of(context).main_tab_menu_event,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          height: Platform.isAndroid ? 1 : 1.5,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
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
      ),
    );
  }
}
