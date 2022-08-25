import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/mixin/send_list_tile_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_member_component_controller.dart';
import 'package:staika_app/presentation/components/base_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 6:49 오후
class SendMemberComponent extends BaseViewWidget<SendMemberComponentController> with SendListTileMixin {
  SendMemberComponent({Key? key}) : super(key: key, controller: SendMemberComponentController(), useDefaultContainer: false);

  @override
  Widget buildChildWidget(SendMemberComponentController? controller) {
    controller!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                '사용자',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              TextField(
                cursorColor: Colors.black,
                textInputAction: TextInputAction.search,
                onSubmitted: (value) => controller.searchMember(
                    isDone: true,
                    error: (errorMsg) {
                      showSnackbar(contentText: errorMsg, bottom: 20);
                    }),
                controller: controller.textEditingController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search, color: Color.fromARGB(255, 207, 207, 207)),
                  suffixIcon: Obx(() {
                    return Visibility(
                      visible: controller.searchKeyword.isNotEmpty,
                      child: CircleIconButton(
                        onPressed: () => controller.clearText(),
                      ),
                    );
                  }),
                  hintText: '사용자를 입력해주세요',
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
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Obx(
            () => Container(
              margin: const EdgeInsets.symmetric(vertical: 20),
              child: Scrollbar(
                controller: controller.getScrollController(),
                child: ListView.builder(
                    controller: controller.getScrollController(),
                    scrollDirection: Axis.vertical,
                    itemCount: controller.friends.length,
                    itemBuilder: (context, index) => getRecentWidget(item: controller.friends[index], imp: controller, onClick: () => controller.selectMember(controller.friends[index]))),
              ),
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

  const CircleIconButton({Key? key, this.size = 20.0, this.icon = Icons.clear, required this.onPressed}) : super(key: key);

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
