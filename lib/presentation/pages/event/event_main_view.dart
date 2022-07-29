import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/event/event_main_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 10:43 오전
class EventMainView extends BaseViewWidget<EventMainController> {
  EventMainView({Key? key})
      : super(
          key: key,
          controller: EventMainController(),
          useDefaultContainer: false,
        );

  List<Widget> _renderEventList() {
    return controller!.eventList.value
        .map((event) => Padding(
              padding: const EdgeInsets.only(
                top: 15,
                left: 20,
                right: 20,
              ),
              child: Container(
                padding: const EdgeInsets.all(20),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xffdbe5fa),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      textAlign: TextAlign.start,
                      style: const TextStyle(fontSize: 16),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        event.content,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ))
        .toList();
  }

  @override
  Widget buildChildWidget(EventMainController? controller) {
    return Obx(() {
      return controller!.eventList.value.length > 0
          ? Column(
              children: [
                ..._renderEventList(),
              ],
            )
          : Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Container(
                    width: 90,
                    height: 90,
                    alignment: Alignment.center,
                    margin: const EdgeInsets.only(top: 70),
                    child: Image.asset('assets/images/ic_recent.png'), //TODO. 이벤트용으로 이미지 교체 필요함
                  ),
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      '이벤트를 준비중입니다.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        color: Color.fromARGB(255, 165, 165, 165),
                      ),
                    ),
                  ),
                ],
              ),
            );
    });
  }
}
