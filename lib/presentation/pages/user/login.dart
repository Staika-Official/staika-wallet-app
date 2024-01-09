import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/flavors.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/error_view_mixin.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/login_controller.dart';

class Login extends BaseViewWidget<LoginController> {
  Login({Key? key}) : super(key: key, controller: LoginController(), useDefaultContainer: false);

  @override
  Widget buildChildWidget(LoginController? controller) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xffF97330),
          image: DecorationImage(
            fit: BoxFit.fitWidth,
            image: AssetImage(
              'assets/images/login_background_image.png',
            ),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: <Widget>[
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      GestureDetector(
                        onTap: F.appFlavor!.name == Flavor.dev.name
                            ? () {
                                // print('Removed All Data');
                                // LocalSaveUseCase().removeAllData();
                              }
                            : null,
                        child: Image.asset('assets/images/icons/icon_brand_image.png', width: 45),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: GestureDetector(
                          key: const Key(TestNameKey.skipOnboard),
                          onTap: F.appFlavor!.name == Flavor.dev.name
                              ? () {
                                  controller!.login(SocialType.test);
                                }
                              : null,
                          child: SvgPicture.asset('assets/images/icons/icon_staika_text.svg'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: Visibility(
                        visible: Platform.isIOS,
                        child: LoginButton(
                            key: const Key(TestNameKey.appleLogin),
                            type: SocialType.apple,
                            onTap: () {
                              _login(SocialType.apple);
                              // controller!.login(SocialType.APPLE);
                            }),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 16, bottom: 20),
                      child: LoginButton(
                          key: const Key(TestNameKey.googleLogin),
                          type: SocialType.google,
                          onTap: () {
                            _login(SocialType.google);
                            // controller!.login(SocialType.GOOGLE);
                          }),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _login(SocialType socialType, {bool forceLogin = false}) async {
    bool? overwrite = await controller?.login(socialType, forceLogin: forceLogin);
    if (overwrite != null && overwrite) {
      if (forceLogin) {
        await Future.delayed(
            const Duration(milliseconds: 500),
            () => showBottom(
                height: getContext().size!.height * 0.35,
                enableDrag: false,
                contentsWidget: ErrorView().singleErrorBottomWidget(Lang.current.logged_in_another_device, () => Get.offAllNamed(Routes.coinList), title: Lang.current.alert)));

        return;
      }

      Get.bottomSheet(
        Container(
          height: getContext().height * 0.35,
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            color: Colors.white,
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
              child: Column(
                children: <Widget>[
                  Center(
                    child: Text(
                      Lang.current.please_confirm,
                      style: const TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        Lang.current.wish_to_logout_from_other_device_and_login,
                        style: const TextStyle(color: Colors.black, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  Row(
                    children: <Widget>[
                      Expanded(
                        flex: 133,
                        child: MaterialButton(
                          onPressed: () {
                            controller!.cancelForceLogin();
                            Get.back();
                          },
                          height: 55,
                          elevation: 0,
                          color: const Color.fromARGB(255, 232, 232, 232),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(15),
                            ),
                          ),
                          child: Text(Lang.current.no, style: const TextStyle(color: Color.fromARGB(255, 115, 115, 115))),
                        ),
                      ),
                      const Spacer(
                        flex: 10,
                      ),
                      Expanded(
                        flex: 202,
                        child: MaterialButton(
                          onPressed: () {
                            Get.back();
                            _login(socialType, forceLogin: true);
                          },
                          height: 55,
                          elevation: 0,
                          color: Colors.black,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(15),
                            ),
                          ),
                          child: Text(
                            Lang.current.yes,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      );
    }
  }
}

class LoginButton extends StatelessWidget {
  const LoginButton({Key? key, required this.onTap, required this.type}) : super(key: key);
  final GestureTapCallback onTap;
  final SocialType type;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          color: type == SocialType.google ? Colors.white : Colors.black,
          borderRadius: BorderRadius.circular(10),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/images/icons/${type == SocialType.google ? 'icon_google' : 'icon_apple_white'}.svg',
              ),
              Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Text(
                  type == SocialType.google ? Lang.current.login_with_google : Lang.current.login_with_apple,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: type == SocialType.google ? Colors.black : Colors.white,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
