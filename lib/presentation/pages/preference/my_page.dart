import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/preference/my_page_controller.dart';

class MyPage extends BaseViewWidget<MyPageController> {
  MyPage({Key? key})
      : super(
          key: key,
          controller: MyPageController(),
          backgroundColor: const Color(0xffF6F7F7),
          disableSafeArea: true,
        );

  @override
  Widget setAppbarTitleChildWidget(MyPageController? controller) {
    return Center(
      child: Text(
        Lang.current.account_info,
        textAlign: TextAlign.center,
        style: const TextStyle(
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
    controller!;
    return SafeArea(
      child: Column(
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
                                : controller.user.value.profileImageUrl.isNotEmpty && controller.user.value.profileImageUrl != '' && controller.user.value.profileImageUrl.startsWith('http')
                                    ? CachedNetworkImageProvider(
                                        controller.user.value.profileImageUrl,
                                      )
                                    : const AssetImage(
                                        'assets/images/img_default_friends.png',
                                      ) as ImageProvider,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                Obx(() {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        InkWell(
                          child: SvgPicture.asset('assets/images/icons/icon_edit_empty.svg'),
                        ),
                        Text(
                          controller.user.value.id == -1
                              ? ''
                              : controller.user.value.nickname == '' || controller.user.value.nickname == controller.user.value.email
                                  ? controller.user.value.email.substring(0, controller.user.value.email.indexOf('@'))
                                  : controller.user.value.nickname,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                        InkWell(
                          borderRadius: BorderRadius.circular(50),
                          onTap: () => controller.modify(),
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
              child: Container(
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
                                Text(
                                  Lang.current.wallet_address,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromARGB(255, 58, 58, 58),
                                  ),
                                ),
                                TextButton.icon(
                                  onPressed: () => controller.copyWalletAddress(),
                                  icon: SvgPicture.asset('assets/images/icons/icon_copy.svg'),
                                  label: Text(
                                    Lang.current.copy_address,
                                    style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 168, 168, 168), fontWeight: FontWeight.w500),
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
                            Text(
                              Lang.current.sns_login,
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color.fromARGB(255, 58, 58, 58)),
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
                                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color.fromARGB(255, 168, 168, 168)),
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
                            Text(
                              Lang.current.email_address,
                              style: const TextStyle(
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
                      title: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          Lang.current.withdraw,
                          style: const TextStyle(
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
