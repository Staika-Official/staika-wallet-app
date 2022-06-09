import 'package:flutter/material.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 6:49 오후
class SendFriendComponent extends StatelessWidget {
  const SendFriendComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
            child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: 2,
              itemBuilder: (context, index) {
                return  ListTile(title:  Text('index $index'),);

              },
            ),
          ),
        ],
      ),
    );
  }
}
