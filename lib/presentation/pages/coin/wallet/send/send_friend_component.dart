import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_friend_component_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 6:49 오후
class SendFriendComponent extends StatelessWidget {
  final logic = Get.put(SendFriendComponentController());
  final TextEditingController _textEditingController = TextEditingController();

  SendFriendComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    _textEditingController.addListener(() {
      logic.setEditText(_textEditingController.text);
    });
    return Container(
      margin: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
          const SizedBox(height: 24),
          Expanded(
            child: Obx(
              () => ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: logic.friends.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(right: 11),
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage(logic.friends[index].profileImage))),
                        ),
                        Expanded(
                          flex: 1,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(logic.friends[index].memberName),
                                  Text(logic.friends[index].memberEmail),
                                ],
                              ),
                              Container(
                                width: 20,
                                height: 20,
                                margin: const EdgeInsets.only(left: 20),
                                alignment: Alignment.centerRight,
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage(logic.friends[index].isFavorite
                                            ? 'assets/images/ic_bookmark_on.png'
                                            : 'assets/images/ic_bookmark_off.png'))),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(24),
                                  onTap: () => logic.selectFavorite(logic.friends[index]),
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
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
