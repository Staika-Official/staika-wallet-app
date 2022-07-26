import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/terms/terms_controller.dart';

class Terms extends BaseViewWidget<TermsController> {
  Terms({Key? key}) : super(key: key, controller: TermsController());

  @override
  Widget setAppbarTitleChildWidget(TermsController? controller) {
    return Obx(() {
      return Text(
        controller!.term.value.title,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.w500,
          height: 18 / 16,
        ),
      );
    });
  }

  @override
  Widget buildChildWidget(TermsController? controller) {
    return Obx(() {
      return Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          controller!.termType.value == 'MARKETING'
              ? Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('마케팅 정보 수신 동의'),
                      Switch.adaptive(
                        activeColor: const Color(0xffF97330),
                        inactiveTrackColor: const Color.fromRGBO(120, 120, 128, 0.16),
                        thumbColor: MaterialStateProperty.all(Colors.white),
                        overlayColor: MaterialStateProperty.all(Colors.transparent),
                        trackColor: MaterialStateProperty.all(const Color(0xffF97330)),
                        value: controller.agreeMarketing.value,
                        onChanged: (val) => controller.toggleSwitch(val),
                      )
                    ],
                  ),
                )
              : Container(),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(controller.term.value.content),
              ),
            ),
          )
        ],
      );
    });
  }
}
