import 'package:flutter/material.dart';
import 'package:staika_app/presentation/pages/coin/main/drawerInterface.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/02
/// Time: 6:26 오후
class CoinMainDrawerComponent<T extends DrawerInterface> extends StatelessWidget {
  final T drawer;
  const CoinMainDrawerComponent({Key? key , required this.drawer}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      key: Key('drawer'),
      child: ListView(
        children: <Widget>[
          Container(
              margin: EdgeInsets.fromLTRB(10, 10, 0, 20),
              child: Text('Staika', style: TextStyle(fontSize: 30))),
          ListTile(


            title: Text('계정 정보'),
            onTap: () => {drawer.closeDrawer()},
          ),
          Divider(),
          ListTile(
            title: Text('즐겨찾기'),
            onTap: () => {},
          ),
          Divider(),
          GestureDetector(
            onTap: () => {},
            child: Container(
              margin: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text('보안'),
                  Text('- 본인인증'),
                  Text('- 간편 비밀번호 변경'),
                ],
              ),
            ),
          ),
          Divider(),
          GestureDetector(
            onTap: () => {},
            child: Container(
              margin: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text('알림'),
                  InkWell(
                    onTap: () {
                      drawer.closeDrawer();
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Row(
                        children: <Widget>[
                          const Expanded(child: Text('- 입출금 알림')),
                          Switch(
                            value: true,
                            onChanged: (bool newValue) {},
                          ),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Row(
                        children: <Widget>[
                          const Expanded(child: Text('- 신규 앱 & 이벤트 알림')),
                          Switch(
                            value: true,
                            onChanged: (bool newValue) {},
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(),
                  ListTile(
                    title: Text('공지사항'),
                    onTap: () => {},
                  ),
                  Divider(),
                  ListTile(
                    title: Text('FAQ'),
                    onTap: () => {},
                  ),
                  Divider(),
                  GestureDetector(
                    onTap: () => {},
                    child: Container(
                      margin: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Text('악관 및 정책'),
                          Text('- 이용 약관'),
                          Text('- 개인정보 처리방침'),
                          Text('- 마케팅 동의'),
                        ],
                      ),
                    ),
                  ),
                  Divider(),
                  ListTile(
                    title: Text('로그아웃'),
                    onTap: () => {},
                  ),
                  Divider(),
                  ListTile(
                    title: Text('버전 정보'),
                    onTap: () => {},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

 