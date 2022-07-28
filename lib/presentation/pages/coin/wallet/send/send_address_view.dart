import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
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
        children: [
          Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '지갑 주소',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  TextField(
                    decoration: InputDecoration(
                      hintText: '받은 주소를 입력해주세요',
                      suffixIcon: Container(
                        width: 24,
                        height: 24,
                        padding: const EdgeInsets.only(left: 20),
                        child: InkWell(
                            onTap: () {
                              Get.toNamed(Routes.coinQRScan);
                            },
                            child: Image.asset('assets/images/ic_qrcode.png')
                        ),
                      ),
                    ),
                    onChanged: (val){
                      logic.address.value = val;
                    },
                    controller: logic.textEditingController,
                  ),

                  const SizedBox(height: 24),
                  Align(
                    alignment: Alignment.center,
                    child: ElevatedButton(
                      onPressed: () {
                        logic.getClipboardData();
                      },
                      child: const Text('주소 붙여넣기'),
                    ),
                  ),
                ],
              ),
          ),
          SizedBox(
            width: double.infinity,
            height: 60,
            child: Obx(() {
              return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    onPrimary: Colors.white,
                    primary: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: logic.address.value.isNotEmpty ? () {
                    logic.next();
                  } : null,
                  child: const Text('다음'));
            }),
          ),
        ],
      ),
    );
  }
}
