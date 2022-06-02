import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/pages/coin/main/drawerInterface.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/02
/// Time: 6:19 오후

class CoinMainController extends GetxController implements DrawerInterface {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void closeDrawer() {
    scaffoldKey.currentState?.openDrawer();
  }

  @override
  void openDrawer() {
    scaffoldKey.currentState?.openEndDrawer();
  }
}