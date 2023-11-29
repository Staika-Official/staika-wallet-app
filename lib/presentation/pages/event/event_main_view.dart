import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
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
    return controller!.eventList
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
      return controller!.eventList.isNotEmpty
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
                    margin: const EdgeInsets.only(top: 100),
                    child: SizedBox(
                      width: 62,
                      child: Image.asset(
                        'assets/images/ic_no_event.png',
                        fit: BoxFit.fitWidth,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Text(
                      Lang.current.event_in_preparation.split('\n')[0],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        height: 26 / 20,
                        letterSpacing: -0.5,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(
                      Lang.current.event_in_preparation.split('\n')[1],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        height: 26 / 16,
                        letterSpacing: -0.5,
                        color: Color(0xff7b7b7b),
                      ),
                    ),
                  ),
                ],
              ),
            );
    });
  }
}
