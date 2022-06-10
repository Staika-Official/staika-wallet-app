import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_friend_component_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 6:49 오후
class SendFriendComponent extends StatelessWidget {
  final logic = Get.put(SendFriendComponentController());

  SendFriendComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    logic.searchFriends();
    return Container(
      margin: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '스타이카 친구 이메일',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const TextField(
            decoration: InputDecoration(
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
                            child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(logic.friends[index].name),
                                Text(logic.friends[index].email),
                              ],
                            ))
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
