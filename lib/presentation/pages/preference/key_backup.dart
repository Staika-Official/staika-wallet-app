import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/preference/key_backup_controller.dart';

class KeyBackup extends BaseViewWidget<KeyBackupController> {
  KeyBackup({Key? key}) : super(key: key, controller: KeyBackupController(), resizeToAvoidBottomInset: true);

  @override
  Widget setAppbarTitleChildWidget(KeyBackupController? controller) {
    return Text(
      Lang.current.backup_key,
      style: const TextStyle(
        color: Colors.black,
        height: 18 / 16,
        fontWeight: FontWeight.w500,
        fontSize: 16,
      ),
    );
  }

  @override
  Widget buildChildWidget(KeyBackupController? controller) {
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(getContext()).size.height - (MediaQuery.of(getContext()).padding.top + MediaQuery.of(getContext()).padding.bottom + 80),
        ),
        child: GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 20, left: 20, right: 20, bottom: 16),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0xffFFEDE8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Image.asset('assets/images/ic_warning.png'),
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 16,
                        bottom: 9,
                      ),
                      child: Text(
                        Lang.current.never_share_key,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          height: 18 / 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Text(
                      Lang.current.never_share_key_desc,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        height: 18 / 14,
                        letterSpacing: -0.3,
                      ),
                      textAlign: TextAlign.center,
                    )
                  ],
                ),
              ),
              Obx(() {
                return Expanded(
                  child: controller!.privateKey.value == ''
                      ? Container(
                          width: double.infinity,
                          padding: const EdgeInsets.only(left: 20, right: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 8, bottom: 8),
                                child: Text(Lang.current.transfer_password),
                              ),
                              TextField(
                                cursorColor: Colors.black,
                                obscureText: true,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                      width: 2,
                                      color: Color(0xffE7E7E7),
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                      width: 2,
                                      color: Color(0xffE7E7E7),
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 15),
                                  hintText: Lang.current.enter_transfer_password,
                                  hintStyle: const TextStyle(
                                    color: Color(0xffcfcfcf),
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    height: 1,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                                onChanged: (password) => controller.updatePassword(password),
                                onSubmitted: (password) => controller.getPrivateKey(),
                              ),
                            ],
                          ),
                        )
                      : Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(top: 20, right: 20, bottom: 14, left: 20),
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: const Color(0xffe7e7e7),
                                    width: 2,
                                  )),
                              child: Text(
                                controller.privateKey.value,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: -0.3,
                                  height: 22 / 18,
                                ),
                              ),
                            ),
                            MaterialButton(
                              onPressed: () {
                                controller.copyPrivateKey();
                                showSnackBar(
                                  contentText: Lang.current.key_copied,
                                );
                              },
                              height: 48,
                              elevation: 0,
                              color: const Color(0xfff4f4f4),
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(10),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.asset('assets/images/icons/icon_copy.svg'),
                                  Text(
                                    Lang.current.copy_clipboard,
                                    style: const TextStyle(
                                      color: Color(0xff7b7b7b),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                );
              }),
              Container(
                padding: const EdgeInsets.only(
                  left: 15,
                  right: 15,
                  bottom: 10,
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: Obx(() {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 0,
                      ),
                      onPressed: controller!.privateKey.value == ''
                          ? controller.isValidPassword.value
                              ? () => controller.getPrivateKey()
                              : null
                          : () => Get.back(),
                      child: controller.privateKey.value == '' ? Text(Lang.current.next) : Text(Lang.current.complete),
                    );
                  }),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
