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
        controller!.termContent.value,
        style: TextStyle(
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
    // TODO: implement buildChildWidget
    return Container(
      child: Obx(() {
        return Text(controller!.termContent.value);
      }),
    );
  }
}
