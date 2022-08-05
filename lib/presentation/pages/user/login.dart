import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/flavors.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/error_view_mixin.dart';
import 'package:staika_app/presentation/manager/user/login_controller.dart';

class Login extends BaseViewWidget<LoginController> {
  Login({Key? key}) : super(key: key, controller: LoginController(), useDefaultContainer: false);

  @override
  Widget buildChildWidget(LoginController? controller) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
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
                        onTap: F.isDev
                            ? () {
                                print('Removed All Data');
                                LocalSaveUseCase().removeAllData();
                              }
                            : () => null,
                        child: Image.asset('assets/images/icons/icon_brand_image.png', width: 45),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: GestureDetector(
                          key: const Key(TestNameKey.skipOnboard),
                          onTap: F.isDev
                              ? () {
                                  controller!.login(SocialType.TEST);
                                }
                              : () => null,
                          child: SvgPicture.asset('assets/images/icons/icon_staika_text.svg'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      LoginButton(
                          key: const Key(TestNameKey.kakaoLogin),
                          filename: 'social_login_kakao',
                          onTap: () {
                            _login(SocialType.KAKAO);
                            // controller!.login(SocialType.KAKAO);
                          }),
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Visibility(
                          visible: Platform.isIOS,
                          child: LoginButton(
                              key: const Key(TestNameKey.appleLogin),
                              filename: 'social_login_apple',
                              onTap: () {
                                _login(SocialType.APPLE);
                                // controller!.login(SocialType.APPLE);
                              }),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16, bottom: 20),
                        child: LoginButton(
                            key: const Key(TestNameKey.googleLogin),
                            filename: 'social_login_google',
                            onTap: () {
                              _login(SocialType.GOOGLE);
                              // controller!.login(SocialType.GOOGLE);
                            }),
                      ),
                    ],
                  ),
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
        showBottom(
            height: getContext().size!.height * 0.35,
            enableDrag: false,
            contentsWidget: ErrorView().singleErrorBottomWidget('사용 중인 계정이 다른 기기에서 로그인하여 접속이 종료 되었습니다.', () => Get.toNamed(Routes.coinList), title: '알림'));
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
                  const Center(
                    child: Text(
                      '확인해주세요',
                      style: TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        '다른 기기에 로그인되어 있습니다. 해당 기기의 로그인을 해제 후 로그인 하시겠습니까?',
                        style: TextStyle(color: Colors.black, fontSize: 16),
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
                          child: const Text('아니요', style: TextStyle(color: Color.fromARGB(255, 115, 115, 115))),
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
                          child: const Text('네', style: TextStyle(color: Colors.white)),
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
  const LoginButton({Key? key, required this.filename, required this.onTap}) : super(key: key);
  final String filename;
  final GestureTapCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Ink(
      width: double.infinity,
      height: 60,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            image: DecorationImage(
              image: AssetImage('assets/images/$filename.png'),
              fit: BoxFit.fitWidth,
            ),
          ),
        ),
      ),
    );
  }
}
