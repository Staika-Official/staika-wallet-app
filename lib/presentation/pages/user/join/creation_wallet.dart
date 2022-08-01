import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/user/join/creation_wallet_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/11
/// Time: 11:32 오전
class CreationWallet extends BaseViewWidget<CreationWalletController> {
  CreationWallet({Key? key}) : super(key: key, controller: CreationWalletController());

  @override
  bool setIsLeadingShow({bool isLeadingShow = true}) {
    return false;
  }

  @override
  showProgressBarUI() {}

  @override
  void dismissProgressBarUI() {}

  @override
  Widget buildChildWidget(CreationWalletController? controller) {
    return Column(
      children: <Widget>[
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(() {
                return Visibility(
                  visible: getProgressValue().value,
                  child: Column(
                    children: [
                      Lottie.asset(
                        'assets/images/loading.json',
                        repeat: true,
                        fit: BoxFit.fill,
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 37),
                        child: const Text(
                          '지갑을 만들고 있습니다.',
                          style: TextStyle(fontSize: 22, color: Colors.black),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 16),
                        child: const Text(
                          '잠시만 기다려 주세요!',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 165, 165, 165),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              Obx(() {
                return Visibility(
                  visible: getErrorProgress().value,
                  child: Column(
                    children: <Widget>[
                      SizedBox(
                        width: 104,
                        height: 104,
                        child: Image.asset("assets/images/ic_alet.png"),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 18),
                        child: const Text(
                          '잠시 후 다시 시도해 주세요.',
                          style: TextStyle(fontSize: 22, color: Colors.black),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 16),
                        child: const Text(
                          '블록체인 네트워크의 불안정 혹은 일시적인\n오류로 지갑 생성을 완료할 수 없었습니다.\n죄송하지만 잠시 후 다시 시도해 주세요.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 165, 165, 165),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              })
            ],
          ),
        ),
        Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            width: double.infinity,
            height: 60,
            child: Obx(() {
              return Visibility(
                  visible: getErrorProgress().value,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          flex: 133,
                          child: MaterialButton(
                            height: 60,
                            elevation: 0,
                            color: Colors.black,
                            disabledColor: const Color(0xffe8e8e8),
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(13),
                              ),
                            ),
                            onPressed: () {
                               controller!.createWallet();
                            },
                            child: const Text(
                              '재시도',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        const Spacer(
                          flex: 10,
                        ),
                        Expanded(
                          flex: 202,
                          child: MaterialButton(
                            height: 60,
                            elevation: 0,
                            color: const Color.fromARGB(255, 232, 232, 232),
                            disabledColor: const Color(0xffe8e8e8),
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(13),
                              ),
                            ),
                            onPressed: () {
                              controller!.laterReTry();
                            },
                            child: const Text(
                              '나중에 다시하기',
                              style: TextStyle(
                                color: Color.fromARGB(255, 115, 115, 115),
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ));
            })),
      ],
    );
  }
}
