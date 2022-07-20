import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/23
/// Time: 6:58 오후
mixin BaseViewMixin  implements OnEventListener<ErrorMessageEvent>{
  final RxBool isProgress = RxBool(false);
  final RxBool isErrorProgress = RxBool(false);
  final Rxn<BuildContext> _context = Rxn<BuildContext>();


  baseViewMixinInit(BuildContext context,NetworkState state){
    setContext(context);
    setNetworkDataHelper(state);
  }
  setErrorConfirmFunc(){}
  setErrorCancelFunc(){}

  setContext(BuildContext context) {
    _context.value = context;
    ///프로그래스바 설정
    isProgress.listen((value) {
      value ? showProgressBarUI() : dismissProgressBarUI();
    });
    RxEventBus.getInstance().registerListener(this);
  }

  ///network progress 바인딩 메소드
  setNetworkDataHelper(NetworkState state) {
    state.getNetWorkState().listen((state) {
      switch (state) {
        case NetWorkState.Idle:
          isErrorProgress.value = false;
          isProgress.value = true;
          break;
        case NetWorkState.Completion:
          isProgress.value = false;
          isErrorProgress.value = false;
          break;
        case NetWorkState.Error:
          isProgress.value = false;
          isErrorProgress.value = true;
          break;
        case NetWorkState.Loading:
          isProgress.value = true;
          isErrorProgress.value = false;
          break;
      }
    });
  }

  BuildContext getContext() {
    return _context.value!;
  }

  void showProgressBar() {
    isProgress.value = true;
  }

  void dismissProgressBar() {
    isProgress.value = false;
  }

  void showProgressBarUI() {
    Get.dialog(const Center(child: CircularProgressIndicator()),
        useSafeArea: true, barrierDismissible: false);
  }

  void dismissProgressBarUI() {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }

  void dismissBottom() {
    if (Get.isBottomSheetOpen ?? false) {
      Get.back();
    }
  }

  void showBottom(
      {double? height,
      required Widget contentsWidget,
      bool isScrollControlled = true,
      bool isDismissible = false}) {
    Get.bottomSheet(
        Container(
          height: height,
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            color: Colors.white,
          ),
          child: SafeArea(
            child: contentsWidget,
          ),
        ),
        isScrollControlled: isScrollControlled,
        isDismissible: isDismissible);
  }

  void showSnackbar(
      {required Text contentText,
      Duration duration = const Duration(seconds: 3),
      Duration animationDuration = const Duration(milliseconds: 200)}) {
    Get.showSnackbar(
      GetSnackBar(
        borderRadius: 50,
        backgroundColor: const Color.fromRGBO(0, 0, 0, 0.6),
        maxWidth: 300,
        margin: const EdgeInsets.only(
          bottom: 100,
        ),
        animationDuration: animationDuration,
        duration: duration,
        messageText: contentText,
      ),
    );
  }
  @override
  void onEvent(ErrorMessageEvent e) {
    // isEventCall.value = e.message;
    showErrorDialog(e.message);
  }

  void showErrorDialog(String message){

    while(Get.isDialogOpen ?? false == false){
      Get.dialog(
        barrierDismissible: false,

        AlertDialog(
          content: Text(message),
          actions: [
            ElevatedButton(onPressed: setErrorCancelFunc, child: const Text('취소'),),
            ElevatedButton(onPressed: setErrorConfirmFunc, child: const Text('확인'),),
          ],
        ),
        );
      break;
    }

  }

}
