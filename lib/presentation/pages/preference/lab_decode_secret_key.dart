import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/domain/use_cases/creation_wallet_password_usecase.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/preference/lab_decode_secrey_key_controller.dart';
import 'package:staika_app/presentation/pages/preference/index.dart';

class LabDecodeSecretKey extends BaseViewWidget<LabDecodeSecretKeyController> {
  LabDecodeSecretKey({Key? key})
      : super(
          key: key,
          controller: LabDecodeSecretKeyController(),
          resizeToAvoidBottomInset: true,
        );

  @override
  Widget setAppbarTitleChildWidget(LabDecodeSecretKeyController? controller) {
    return const Text(
      '실험실',
      style: TextStyle(
        color: Colors.black,
        fontSize: 16,
        height: 18 / 16,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  List<Widget> renderDecryptedSecretKeyList() => controller!.decodedSecretKeyList.isEmpty
      ? [
          const Center(
            child: Text('복호화 버튼을 눌러주세요'),
          )
        ]
      : controller!.decodedSecretKeyList
          .asMap()
          .entries
          .map((item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                child: Text('${item.key + 1}. ${item.value}'),
              ))
          .toList();

  @override
  Widget buildChildWidget(LabDecodeSecretKeyController? controller) {
    return Obx(() {
      return GestureDetector(
        onTap: FocusScope.of(getContext()).unfocus,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 20),
              child: Text(
                '기 교체된 유저 지갑 복호화 테스트',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
              child: Text('${Platform.operatingSystem.toUpperCase()} - ${Platform.isAndroid ? controller!.androidInfo.value?.version.sdkInt ?? '' : controller?.iosInfo.value?.systemVersion ?? ''}'),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
              child: Text(Platform.isAndroid ? controller?.androidInfo.value?.model ?? '' : controller?.iosInfo.value?.utsname.machine ?? ''),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
              child: Text('E-mail: \n${controller?.testEmail}'),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
              child: Text('Encrypted SecretKey: \n${controller?.testSecretKey}'),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
              child: Text('Decoded SecretKey: \n${controller?.decodedSecretKey.value ?? '복호화 실패'}'),
            ),
            SectionBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                    child: Text(
                      '테스트 지갑 생성',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                    child: TextField(
                      controller: controller!.passwordController,
                      enabled: !controller.isCreatingWallets.value,
                      onChanged: (_) => controller.updatePassword(),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 20),
                    child: Visibility(
                      visible: controller.formStatus.value == FormStatus.insufficient,
                      child: const Text(
                        '비밀번호가 유효하지 않습니다.',
                        style: TextStyle(
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ),
                  Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                      child: ElevatedButton(
                        onPressed: controller.formStatus.value == FormStatus.sufficient && !controller.isCreatingWallets.value ? () => controller.createTestWallet() : null,
                        child: controller.isCreatingWallets.value ? const SizedBox(width: 10, height: 10, child: CircularProgressIndicator()) : const Text('지갑생성'),
                      ))
                ],
              ),
            ),
            Expanded(
              child: SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: SectionBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                        child: Text(
                          '테스트 지갑 복호화 테스트',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                        child: Row(
                          children: [
                            Expanded(
                              child: DropdownButton(
                                items: [
                                  ...controller.emailList.map(
                                    (email) => DropdownMenuItem(
                                      value: email,
                                      child: controller.isFetchingEmails.value ? const SizedBox(width: 10, height: 10, child: CircularProgressIndicator()) : Text(email),
                                    ),
                                  ),
                                ],
                                value: controller.selectedEmail.value,
                                onChanged: (value) => controller.selectEmail(value as String?),
                              ),
                            ),
                            ElevatedButton(
                                onPressed: controller.isFetchingWallets.value ? null : () => controller.initDecodingTest(),
                                child: controller.isFetchingWallets.value ? const SizedBox(width: 10, height: 10, child: CircularProgressIndicator()) : const Text('복호화'))
                          ],
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                            child: controller.isFetchingWallets.value
                                ? const SizedBox(
                                    width: double.infinity,
                                    height: 50,
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  )
                                : Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ...renderDecryptedSecretKeyList(),
                                    ],
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      );
    });
  }
}
