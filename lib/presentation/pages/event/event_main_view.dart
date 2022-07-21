import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/event/event_main_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 10:43 오전
class EventMainView extends BaseViewWidget<EventMainController> {
  EventMainView({Key? key}) : super(
          key: key,
          controller: EventMainController(),
          useDefaultContainer: false,
        );

  @override
  Widget buildChildWidget(EventMainController? controller) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 16),
      child: Container(),
      // child: Obx(
      //   () => ListView.builder(
      //     key: const Key(TestNameKey.list),
      //     scrollDirection: Axis.vertical,
      //     itemCount: controller!.rxItems.length,
      //     itemBuilder: (context, index) {
      //       return InkWell(
      //         onTap: () => {Get.toNamed(Routes.eventDetail)},
      //         child: Card(
      //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      //           elevation: 4,
      //           margin: const EdgeInsets.only(left: 15, right: 15, bottom: 12),
      //           child: ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.network(controller.rxItems[index].download_url, height: 127, fit: BoxFit.cover)),
      //         ),
      //       );
      //     },
      //   ),
      // ),
    );
  }
}
