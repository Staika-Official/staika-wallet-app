import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/mixin/send_list_tile_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_friend_component_controller.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_price_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 6:49 오후
class SendFriendComponent extends StatelessWidget with SendListTileMixin {
  final logic = Get.put(SendFriendComponentController());
  final TextEditingController _textEditingController = TextEditingController();

  SendFriendComponent({Key? key})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    _textEditingController.addListener(() {
      logic.setEditText(_textEditingController.text);
    });
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                '스타이카 친구 이메일',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              TextField(
                controller: _textEditingController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search, color: Color.fromARGB(255, 207, 207, 207)),
                  suffixIcon: Obx(() {
                    return Visibility(
                      visible: logic.searchKeyword.isNotEmpty,
                      child: CircleIconButton(
                        onPressed: () => _textEditingController.clear(),
                      ),
                    );
                  }),
                  hintText: '이메일주소를 입력해주세요',
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Obx(
            () => Container(
              margin: const EdgeInsets.symmetric(vertical: 20),
              child: ListView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: logic.friends.length,
                  itemBuilder: (context, index) => getRecentWidget(
                      item: logic.friends[index],
                      imp: logic,
                      onClick: () => Get.to(() => SendPriceView()))),
            ),
          ),
        ),
      ],
    );
  }
}

class CircleIconButton extends StatelessWidget {
  final double size;
  final GestureTapCallback onPressed;
  final IconData icon;

  CircleIconButton({this.size = 20.0, this.icon = Icons.clear, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: onPressed,
        child: SizedBox(
            width: size,
            height: size,
            child: Stack(
              alignment: Alignment.centerRight,
              children: <Widget>[
                Container(
                  width: size,
                  height: size,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.grey[300]),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: size * 0.6, // 60% width for icon
                  ),
                )
              ],
            )));
  }
}
