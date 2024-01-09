import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/error_view_mixin.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/preference/my_page_edit_controller.dart';

class MyPageEdit extends BaseViewWidget<MyPageEditController> {
  static const maxNicknameLength = 20;

  MyPageEdit({Key? key}) : super(key: key, controller: MyPageEditController(), disableSafeArea: false, backgroundColor: const Color(0xffF6F7F7));

  @override
  Widget buildChildWidget(MyPageEditController? controller) {
    controller!;
    return Column(
      children: <Widget>[
        Container(
          width: double.infinity,
          color: const Color(0xffF6F7F7),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Obx(() {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: GestureDetector(
                      onTap: () => controller.pickImage((msg) => showSnackBar(contentText: msg)),
                      child: Stack(
                        alignment: Alignment.bottomRight,
                        children: <Widget>[
                          CircleAvatar(
                            radius: 35,
                            backgroundColor: Colors.white,
                            foregroundImage: controller.pickedImage.value != null
                                ? FileImage(
                                    File(controller.pickedImage.value!.path),
                                  )
                                : controller.user.value.profileImageUrl.isNotEmpty && controller.user.value.profileImageUrl.startsWith('http')
                                    ? CachedNetworkImageProvider(
                                        controller.user.value.profileImageUrl,
                                      )
                                    : const AssetImage(
                                        'assets/images/img_default_friends.png',
                                      ) as ImageProvider,
                          ),
                          SizedBox(
                            width: 18,
                            height: 18,
                            child: SvgPicture.asset('assets/images/icons/icon_camera.svg'),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              Obx(() {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  child: TextField(
                    controller: controller.nicknameController,
                    onChanged: (nickName) => controller.updateNickName(nickName),
                    cursorColor: Colors.black,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      height: 1,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 10,
                      ),
                      focusedBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xffA5A5A5),
                          width: 1,
                          style: BorderStyle.solid,
                        ),
                      ),
                      border: const UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xffA5A5A5),
                          width: 1,
                          style: BorderStyle.solid,
                        ),
                      ),
                      counter: Center(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(
                              color: Color(0xffa8a8a8),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              height: 20 / 12,
                              letterSpacing: -0.5,
                            ),
                            children: [
                              TextSpan(
                                text: controller.user.value.nickname == '' ? controller.nicknameController.text.length.toString() : controller.user.value.nickname.length.toString(),
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 13,
                                ),
                              ),
                              const TextSpan(
                                text: ' / ',
                              ),
                              TextSpan(text: maxNicknameLength.toString()),
                            ],
                          ),
                        ),
                      ),
                    ),
                    maxLength: maxNicknameLength,
                  ),
                );
              }),
            ],
          ),
        ),
        Expanded(
          child: Container(
            color: Colors.white,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Obx(() {
                return Container(
                  width: double.infinity,
                  padding: controller.isKeyboardVisible.value ? EdgeInsets.zero : const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  child: MaterialButton(
                    height: 60,
                    elevation: 0,
                    color: Colors.black,
                    disabledColor: const Color(0xffe8e8e8),
                    shape: RoundedRectangleBorder(
                      borderRadius: controller.isKeyboardVisible.value
                          ? BorderRadius.zero
                          : const BorderRadius.all(
                              Radius.circular(13),
                            ),
                    ),
                    onPressed: () {
                      FocusScope.of(getContext()).requestFocus(FocusNode());
                      controller.updateMemberInfo((msg) => showSnackBar(contentText: msg));
                    },
                    child: Text(
                      Lang.current.confirm,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ],
    );
  }

  @override
  bool setIsLeadingShow({bool isLeadingShow = true}) {
    return false;
  }

  @override
  Widget setAppbarTrailingChildWidget(MyPageEditController? controller) {
    return SizedBox(
      width: 18,
      height: 18,
      child: InkWell(
        onTap: () => Get.back(),
        child: SvgPicture.asset('assets/images/icons/icon_close.svg'),
      ),
    );
  }

  @override
  void showErrorMessage(ErrorMessageEvent event, ErrorView view) {
    switch (event.type) {
      case ErrorViewType.normal:
        showBottom(
            height: getContext().height * 0.35,
            contentsWidget: view.defaultErrorBottomWidget(event.message, () {
              Get.back();
              openAppSettings();
            }, () => Get.back(), title: event.title));
        break;
      case ErrorViewType.confirm:
        super.showErrorMessage(event, view);
        break;
    }
  }
}
