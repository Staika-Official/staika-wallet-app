import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PasswordController extends GetxController {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final RxString password = ''.obs;
  final RxString confirmPassword = ''.obs;
  final RxBool isLoaded = false.obs;

  void showWarning() {
    Get.bottomSheet(
      isDismissible: false,
      Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            )),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 25, bottom: 25),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      width: 80,
                      height: 80,
                      clipBehavior: Clip.antiAlias,
                      child: CachedNetworkImage(
                        imageUrl: "https://picsum.photos/80/80",
                        placeholder: (context, url) => const CircularProgressIndicator(),
                        errorWidget: (context, url, error) => const Icon(Icons.error),
                      ),
                    ),
                    const Text(
                      '확인해주세요',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 22,
                        height: 30 / 22,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(top: 10),
                      child: Text(
                        '스타이카 월렛은 회원님의 비밀번호를\n저장하지 않기 때문에 비밀번호 찾기 또한\n불가능 합니다. 설정하신 비밀번호는\n반드시 안전하게 보관해 주시길 바랍니다.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          height: 24 / 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: MaterialButton(
                  height: 50,
                  elevation: 0,
                  color: Colors.black,
                  disabledColor: const Color(0xffe8e8e8),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(13),
                    ),
                  ),
                  onPressed: () => {Get.back()},
                  child: Text(
                    '확인했습니다',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  void onReady() {
    showWarning();
    super.onReady();
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  void updatePassword(password, type) {
    switch (type) {
      case 'PW':
        this.password.value = password;
        break;
      case 'PW_CONFIRM':
        confirmPassword.value = password;
        break;
    }
  }

  void initComponent(callback) {
    callback();
  }
}
