import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/components/mixin/base_view_mixin.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_address_component_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 5:49 오후
class SendAddressView extends StatelessWidget with BaseViewMixin {
  final logic = Get.put(SendAddressComponentController());

  SendAddressView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    baseViewMixinInit(context, logic);
    return Container(
      margin: const EdgeInsets.all(24),
      child: Column(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Lang.current.wallet_address,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                TextField(
                  cursorColor: Colors.black,
                  decoration: InputDecoration(
                    hintText: Lang.current.enter_receiving_address,
                    hintStyle: const TextStyle(
                      color: Color(0xffcfcfcf),
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      height: 1,
                      letterSpacing: -0.5,
                    ),
                    border: const UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xffcfcfcf),
                        width: 2,
                        style: BorderStyle.solid,
                      ),
                    ),
                    focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xff7b7b7b),
                      ),
                    ),
                    suffixIcon: Container(
                      width: 24,
                      height: 24,
                      padding: const EdgeInsets.only(left: 20),
                      child: InkWell(
                          onTap: () {
                            Get.toNamed(Routes.coinQRScan);
                          },
                          child: Image.asset('assets/images/ic_qrcode.png')),
                    ),
                  ),
                  onChanged: (val) {
                    logic.address.value = val;
                  },
                  controller: logic.textEditingController,
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 25),
                  child: Align(
                    alignment: Alignment.center,
                    child: MaterialButton(
                      height: 48,
                      elevation: 0,
                      focusElevation: 0,
                      highlightElevation: 0,
                      color: const Color(0xfff4f4f4),
                      disabledColor: const Color(0xfff4f4f4),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10),
                        ),
                      ),
                      onPressed: () => {logic.getClipboardData()},
                      child: Text(
                        Lang.current.paste_address,
                        style: const TextStyle(
                          color: Color(0xff7b7b7b),
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ),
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
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                onPressed: logic.address.value.isNotEmpty
                    ? () {
                        logic.next();
                      }
                    : null,
                child: Text(Lang.current.next),
              );
            }),
          ),
        ],
      ),
    );
  }
}
