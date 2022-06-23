import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/default_container.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/22
/// Time: 3:54 오후

abstract class BaseViewWidget<T extends GetxController> extends StatelessWidget {
  final T? controller;
  final bool useDefaultContainer;
  final RxBool _isProgress = RxBool(false);
  final Rxn<BuildContext> _context = Rxn<BuildContext>();

  BaseViewWidget({Key? key,  this.controller, this.useDefaultContainer = true})
      : super(key: key);

  Widget buildChildWidget({T? controller});

  //todo: titleChild 구현시 오버로딩 필요.
  Widget buildAppbarTitleChild() {
    return const SizedBox();
  }

  @override
  Widget build(BuildContext context) {
    _init(context);

    if (useDefaultContainer) {
      return DefaultContainer(

          titleChild: setAppbarTitleChildWidget(controller: controller), child: buildChildWidget(controller: controller));
    }
    return buildChildWidget();
  }
  @protected
  _init(BuildContext context){
    _context.value = context;

    Get.put(controller);

    ///프로그래스바 설정
    _isProgress.listen((value) {
      value ? _showProgressBarUI() : _dismissProgressBarUI();
    });

  }

  BuildContext getContext() {
    return _context.value!;
  }

  void showProgressBar() {
    _isProgress.value = true;
  }

  void dismissProgressBar() {
    _isProgress.value = false;
  }

  void _showProgressBarUI() {
    Get.dialog(const Center(child: CircularProgressIndicator()),
        useSafeArea: true, barrierDismissible: false);
    // Future.delayed(Duration(seconds: 1),(){
    //   dismissProgressBar();
    // });
  }

  void _dismissProgressBarUI() {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }

  @protected
  Widget setAppbarTitleChildWidget({T? controller}) {
    return const SizedBox();
  }

  void showBottom({double height = 80, required Widget contentsWidget}) {
    Get.bottomSheet(
      contentsWidget,
      isScrollControlled: true,
    );
  }

  void dismissBottom() {
    if (Get.isBottomSheetOpen ?? false) {
      Get.back();
    }
  }
}

abstract class BaseTabViewWidget<T extends GetxController> extends BaseViewWidget<T> {
  final int tabCount;
  BaseTabViewWidget({Key? key, required this.tabCount , T? controller, useDefaultContainer = true})
      : super(key: key, controller: controller, useDefaultContainer: useDefaultContainer);

  @override
  Widget build(BuildContext context) {
    _init(context);

    if (useDefaultContainer) {
      return DefaultTabController(
        length: tabCount,
        child: DefaultContainer(
            titleChild: setAppbarTitleChildWidget(controller: controller), child: buildChildWidget(controller: controller)),
      );

    }
    return DefaultTabController(
        length: tabCount,
      child: buildChildWidget(controller: controller),
    );
  }

}
