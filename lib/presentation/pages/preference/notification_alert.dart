import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/default_container.dart';
import 'package:staika_app/presentation/pages/preference/notification_controller.dart';

class NotificationAlert extends StatelessWidget {
  NotificationController controller = Get.put(NotificationController());

  NotificationAlert({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultContainer(
      titleChild: const Text(
        '알림',
        style: TextStyle(
          color: Colors.black,
          height: 18 / 16,
          fontWeight: FontWeight.w500,
          fontSize: 16,
        ),
      ),
      child: Column(
        children: [
          Container(
            height: 55,
            padding: const EdgeInsets.only(
              left: 20,
              top: 12,
              right: 15,
              bottom: 12,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '입출금 알림',
                  style: TextStyle(
                    color: Color(0xff3a3a3a),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.5,
                  ),
                ),
                Obx(() {
                  return Switch.adaptive(
                    activeColor: const Color(0xffF97330),
                    inactiveTrackColor: const Color.fromRGBO(120, 120, 128, 0.16),
                    thumbColor: MaterialStateProperty.all(Colors.white),
                    overlayColor: MaterialStateProperty.all(Colors.transparent),
                    trackColor: MaterialStateProperty.all(const Color(0xffF97330)),
                    value: controller.transactionNotification.value,
                    onChanged: (val) => controller.toggleSwitch(val, 'TRANS'),
                  );
                }),
              ],
            ),
          ),
          Container(
            height: 55,
            padding: const EdgeInsets.only(
              left: 20,
              top: 12,
              right: 15,
              bottom: 12,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '신규 앱 & 이벤트 알림',
                  style: TextStyle(
                    color: const Color(0xff3a3a3a),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.5,
                  ),
                ),
                Obx(() {
                  return Switch.adaptive(
                    activeColor: const Color(0xffF97330),
                    inactiveTrackColor: const Color.fromRGBO(120, 120, 128, 0.16),
                    thumbColor: MaterialStateProperty.all(Colors.white),
                    overlayColor: MaterialStateProperty.all(Colors.transparent),
                    trackColor: MaterialStateProperty.all(const Color(0xffF97330)),
                    value: controller.eventNotification.value,
                    onChanged: (val) => controller.toggleSwitch(val, 'EVENT'),
                  );
                }),
              ],
            ),
          )
        ],
      ),
    );
  }
}
