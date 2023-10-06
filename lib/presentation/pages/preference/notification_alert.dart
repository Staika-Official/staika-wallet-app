import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/preference/notification_controller.dart';

class NotificationAlert extends BaseViewWidget<NotificationController> {
  NotificationAlert({Key? key}) : super(key: key, controller: NotificationController());

  @override
  Widget setAppbarTitleChildWidget(NotificationController? controller) {
    return Text(
      Lang.current.alert,
      style: const TextStyle(
        color: Colors.black,
        height: 18 / 16,
        fontWeight: FontWeight.w500,
        fontSize: 16,
      ),
    );
  }

  @override
  Widget buildChildWidget(NotificationController? controller) {
    return Column(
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
              Text(
                Lang.current.transfer_notification,
                style: const TextStyle(
                  color: Color(0xff3a3a3a),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.5,
                ),
              ),
              Obx(() {
                return Switch.adaptive(
                  activeColor: const Color(0xffF97330),
                  activeTrackColor: const Color(0xffF97330),
                  inactiveTrackColor: const Color.fromRGBO(120, 120, 128, 0.16),
                  thumbColor: MaterialStateProperty.all(Colors.white),
                  overlayColor: MaterialStateProperty.all(Colors.transparent),
                  value: controller!.transactionNotification.value,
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
              Text(
                Lang.current.news_event_notification,
                style: const TextStyle(
                  color: Color(0xff3a3a3a),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.5,
                ),
              ),
              Obx(() {
                return Switch.adaptive(
                  activeColor: const Color(0xffF97330),
                  activeTrackColor: const Color(0xffF97330),
                  inactiveTrackColor: const Color.fromRGBO(120, 120, 128, 0.16),
                  thumbColor: MaterialStateProperty.all(Colors.white),
                  overlayColor: MaterialStateProperty.all(Colors.transparent),
                  value: controller!.eventNotification.value,
                  onChanged: (val) => controller.toggleSwitch(val, 'EVENT'),
                );
              }),
            ],
          ),
        )
      ],
    );
  }
}
