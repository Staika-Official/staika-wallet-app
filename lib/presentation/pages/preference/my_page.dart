import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/preference/my_page_controller.dart';

class MyPage extends BaseViewWidget<MyPageController> {
  final TextEditingController _nickname_controller = TextEditingController();

  MyPage({Key? key})
      : super(
          key: key,
          controller: MyPageController(),
          backgroundColor: Color(0xffF6F7F7),
          disableSafeArea: true,
        );

  @override
  Widget setAppbarTitleChildWidget(MyPageController? controller) {
    return const Center(
      child: Text(
        '계정 정보',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.w500,
          height: 18 / 16,
        ),
      ),
    );
  }

  @override
  Widget buildChildWidget(MyPageController? controller) {
    return SafeArea(
      child: Column(
        children: <Widget>[
          Container(
            width: double.infinity,
            color: Color(0xffF6F7F7),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Obx(() {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Stack(
                        alignment: Alignment.bottomRight,
                        children: <Widget>[
                          CircleAvatar(
                            radius: 35,
                            backgroundColor: Colors.white,
                            foregroundImage: controller!.pickedImage.value != null
                                ? FileImage(
                                    File(controller.pickedImage.value!.path),
                                  )
                                : controller.user.value.profileImageUrl.isNotEmpty
                                    ? CachedNetworkImageProvider(
                                        controller.user.value.profileImageUrl,
                                      )
                                    : const AssetImage(
                                        'assets/images/img_default_friends.png',
                                      ) as ImageProvider,
                          ),
                          controller.isEditMode.value
                              ? InkWell(
                                  onTap: () => controller.pickImage(),
                                  child: SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: SvgPicture.asset('assets/images/icons/icon_camera.svg'),
                                  ))
                              : Container(
                                  width: 0,
                                ),
                        ],
                      ),
                    ),
                  );
                }),
                Obx(() {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    child: controller!.isEditMode.value
                        ? TextField(
                            controller: _nickname_controller,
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
                                        text: controller.user.value.nickname.length.toString(),
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 13,
                                        ),
                                      ),
                                      const TextSpan(
                                        text: ' / ',
                                      ),
                                      TextSpan(text: controller.maxNickNameLength.toString()),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            maxLength: controller.maxNickNameLength,
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Text(
                                controller.user.value.nickname == '' || controller.user.value.nickname == controller.user.value.email ? '사용자' : controller.user.value.nickname,
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                              ),
                              InkWell(
                                borderRadius: BorderRadius.circular(50),
                                onTap: () => controller.toggleEditMode(textController: _nickname_controller),
                                child: SvgPicture.asset('assets/images/icons/icon_edit.svg'),
                              ),
                            ],
                          ),
                  );
                }),
              ],
            ),
          ),
          Obx(() {
            return Expanded(
              child: controller!.isEditMode.value
                  ? Container(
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
                              onPressed: () => controller.updateMemberInfo((error) {
                                FocusScope.of(getContext()).requestFocus(FocusNode());
                                toast(msg: error);
                              } ),
                              child: const Text(
                                '확인',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    )
                  : Container(
                      color: Colors.white,
                      child: Column(
                        children: [
                          ListTile(
                            title: Padding(
                              padding: const EdgeInsets.only(left: 8.0, right: 8.0, bottom: 8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: <Widget>[
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        '지갑주소',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: Color.fromARGB(255, 58, 58, 58),
                                        ),
                                      ),
                                      TextButton.icon(
                                        onPressed: () => controller.copyWalletAddress(),
                                        icon: SvgPicture.asset('assets/images/icons/icon_copy.svg'),
                                        label: const Text(
                                          '주소복사',
                                          style: TextStyle(fontSize: 14, color: Color.fromARGB(255, 168, 168, 168), fontWeight: FontWeight.w500),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    controller.address.value,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.end,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: Color.fromARGB(255, 168, 168, 168),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            onTap: () {},
                          ),
                          const Divider(
                            height: 2,
                            thickness: 2,
                            color: Color(0xffcfcfcf),
                          ),
                          ListTile(
                            title: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  const Text(
                                    'SNS로그인',
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color.fromARGB(255, 58, 58, 58)),
                                  ),
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: controller.providerList.map((provider) {
                                        return Row(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(left: 10),
                                              child: SvgPicture.asset(controller.getSocialIcon(provider)),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(left: 6.0),
                                              child: Text(
                                                provider,
                                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color.fromARGB(255, 168, 168, 168)),
                                              ),
                                            ),
                                          ],
                                        );
                                      }).toList(),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            onTap: () {},
                          ),
                          const Divider(
                            height: 2,
                            thickness: 2,
                            color: Color.fromARGB(255, 242, 243, 245),
                          ),
                          ListTile(
                            title: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  const Text(
                                    '이메일 주소',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Color.fromARGB(255, 58, 58, 58),
                                    ),
                                  ),
                                  Obx(() {
                                    return Text(
                                      controller.user.value.email,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Color.fromARGB(255, 168, 168, 168),
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            ),
                            onTap: () {},
                          ),
                          const Divider(
                            height: 12,
                            thickness: 12,
                            color: Color(0xffF6F7F7),
                          ),
                          ListTile(
                            title: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '탈퇴하기',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color.fromARGB(255, 58, 58, 58),
                                ),
                              ),
                            ),
                            trailing: SvgPicture.asset('assets/images/icons/icon_chevron_right_grey.svg'),
                            onTap: () {
                              Get.toNamed(Routes.withdrawAccount);
                            },
                          ),
                        ],
                      ),
                    ),
            );
          }),
        ],
      ),
    );
  }
}
