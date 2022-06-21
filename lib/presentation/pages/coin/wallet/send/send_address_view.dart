import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_address_component_controller.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_price_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 5:49 오후
class SendAddressView extends StatelessWidget {
  final logic = Get.put(SendAddressComponentController());

  SendAddressView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '지갑 주소',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          Stack(
            children: [
              const TextField(
                decoration: InputDecoration(
                  hintText: '받은 주소를 입력해주세요',
                ),
              ),
              Container(
                height: 45,
                width: 45,
                alignment: Alignment.centerRight,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage('assets/images/ic_qrcode.png'))),
                child: InkWell(
                  borderRadius: BorderRadius.circular(24),
                  onTap: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.center,
            child: ElevatedButton(
              onPressed: () => {
                Get.to(() =>  SendPriceView())
              },
              child: const Text('주소 붙여넣기'),
            ),
          )
        ],
      ),
    );
  }
}
