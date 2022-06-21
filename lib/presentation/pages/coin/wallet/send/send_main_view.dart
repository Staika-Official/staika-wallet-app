import 'package:flutter/material.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_address_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_favorite_component.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_friend_component.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_recent_component.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/09
/// Time: 6:40 오후
class SendMainView extends StatelessWidget {
  const SendMainView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.black),
          backgroundColor: Colors.white,
          shadowColor: Colors.transparent,
          title: const Text('보내기',style: TextStyle(color: Colors.black),),
        ),
        body: Column(
          children: [
            Container(
              height: 47,
              margin: const EdgeInsets.only(left: 20,right: 20),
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
                labelStyle: const TextStyle(fontSize: 12),
                tabs: const [
                  Tab(
                    text: '친구',

                  ),
                  Tab(text: '최근'),
                  Tab(text: '즐겨찾기'),
                  Tab(text: '주소'),
                ],
              ),
            ),
              Expanded(
              child: TabBarView(
                children: [
                  SendFriendComponent(),
                  SendRecentComponent(),
                  SendFavoriteComponent(),
                  SendAddressView(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
