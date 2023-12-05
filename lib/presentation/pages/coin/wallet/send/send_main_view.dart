import 'dart:io';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_main_controller.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_address_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_favorite_component.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_member_component.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_recent_component.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 6:40 오후
class SendMainView extends BaseTabViewWidget<SendMainController> {
  SendMainView({Key? key}) : super(key: key, tabCount: 4, controller: SendMainController());

  @override
  Widget buildChildWidget(SendMainController? controller) {
    return Column(
      children: [
        Container(
          height: 47,
          margin: const EdgeInsets.only(left: 20, right: 20),
          decoration: BoxDecoration(
            color: const Color(0xffF0F0F0),
            borderRadius: BorderRadius.circular(25.0),
          ),
          child: TabBar(
            controller: controller!.tabController,
            splashBorderRadius: BorderRadius.circular(25.0),
            dividerColor: Colors.transparent,
            indicatorColor: Colors.transparent,
            padding: const EdgeInsets.all(4),
            indicatorSize: TabBarIndicatorSize.tab,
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
            labelColor: Colors.black,
            unselectedLabelColor: const Color(0xffA5A5A5),
            labelStyle: const TextStyle(fontSize: 12),
            tabs: [
              Tab(
                child: AutoSizeText(
                  Lang.current.member,
                  minFontSize: 10,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 16,
                    height: Platform.isAndroid ? 1 : 1.5,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              Tab(
                child: AutoSizeText(
                  Lang.current.recent,
                  minFontSize: 10,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 16,
                    height: Platform.isAndroid ? 1 : 1.5,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              Tab(
                child: AutoSizeText(
                  Lang.current.favourite,
                  minFontSize: 10,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 16,
                    height: Platform.isAndroid ? 1 : 1.5,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              Tab(
                child: AutoSizeText(
                  Lang.current.address,
                  minFontSize: 10,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 16,
                    height: Platform.isAndroid ? 1 : 1.5,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: controller.tabController,
            children: [
              SendMemberComponent(),
              SendRecentComponent(),
              SendFavoriteComponent(),
              SendAddressView(),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget setAppbarTitleChildWidget(GetxController? controller) {
    return Text(
      Lang.current.send,
      style: const TextStyle(color: Colors.black, fontSize: 16),
      textAlign: TextAlign.center,
    );
  }
}
