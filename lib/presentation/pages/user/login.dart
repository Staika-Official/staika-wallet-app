import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/error_view_mixin.dart';
import 'package:staika_app/presentation/manager/user/login_controller.dart';

class Login extends BaseViewWidget<LoginController> {
  Login({Key? key}) : super(key: key, controller: LoginController(), useDefaultContainer: false);

  @override
  Widget buildChildWidget(LoginController? controller) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: <Widget>[
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  GestureDetector(
                    onTap: () {
                      print('Removed All Data');
                      LocalSaveUseCase().removeAllData();
                    },
                    child: CircleAvatar(
                      minRadius: 55.0,
                      child: Text('STIK'),
                    ),
                  ),
                  SizedBox(
                    height: 10.0,
                  ),
                  InkWell(
                    key: const Key(TestNameKey.skipOnboard),
                    onTap: () {
                      controller!.login(SocialType.TEST);
                    },
                    child: Text(
                      'STAIKA',
                      textScaleFactor: 1.5,
                    ),
                  ),
                ],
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
                    const SizedBox(height: 8),
                    Visibility(
                      visible: Platform.isIOS,
                      child: LoginButton(
                          key: const Key(TestNameKey.appleLogin),
                          filename: 'social_login_apple',
                          onTap: () {
                            _login(SocialType.APPLE);
                            // controller!.login(SocialType.APPLE);
                          }),
                    ),
                    const SizedBox(height: 8),
                    LoginButton(
                        key: const Key(TestNameKey.googleLogin),
                        filename: 'social_login_google',
                        onTap: () {
                          _login(SocialType.GOOGLE);
                          // controller!.login(SocialType.GOOGLE);
                        }),
                    Visibility(
                        visible: Platform.isAndroid,
                        child: const SizedBox(height: 16,)
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _login(SocialType socialType, {bool forceLogin = false}) async{
    bool? overwrite = await controller?.login(socialType, forceLogin : forceLogin);
    if(overwrite != null && overwrite){
      if(forceLogin){
        showBottom(height: getContext().size!.height * 0.35,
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
                            child: const Text('아니요',
                                style: TextStyle(color: Color.fromARGB(255, 115, 115, 115))
                            ),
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
                            child: const Text('네',
                                style: TextStyle(color: Colors.white)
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
  const LoginButton({Key? key, required this.filename, required this.onTap}) : super(key: key);
  final String filename;
  final GestureTapCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Ink(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        image: DecorationImage(
          image: AssetImage('assets/images/$filename.png'),
          fit: BoxFit.fitWidth,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
      ),
    );
  }
}
