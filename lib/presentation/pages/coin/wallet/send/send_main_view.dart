import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:staika_app/presentation/components/base_view.dart';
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
   SendMainView({Key? key}) : super(key: key,tabCount: 4 , controller: SendMainController());

  @override
  Widget buildChildWidget(SendMainController? controller) {

    return Column(
      children: [
        Container(
          height: 47,
          margin: const EdgeInsets.only(left: 20,right: 20),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(25.0),
          ),
          child: TabBar(
            controller: controller!.tabController,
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
              Tab(child:Text('회원',style: TextStyle(fontSize: 16),),),
              Tab(child:Text('최근',style: TextStyle(fontSize: 16),),),
              Tab(child:AutoSizeText('즐겨찾기',style: TextStyle(fontSize: 16),maxLines: 1,),),
              Tab(child:Text('주소',style: TextStyle(fontSize: 16),),),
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
     return const Text('보내기',style: TextStyle(color: Colors.black,fontSize: 16),textAlign: TextAlign.center,);
   }

}
