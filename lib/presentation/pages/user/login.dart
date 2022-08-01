import 'dart:io';

import 'package:flutter/material.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/components/base_view.dart';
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
                          controller!.login(SocialType.KAKAO);
                        }),
                    const SizedBox(height: 8),
                    Visibility(
                      visible: Platform.isIOS,
                      child: LoginButton(
                          key: const Key(TestNameKey.appleLogin),
                          filename: 'social_login_apple',
                          onTap: () {
                            controller!.login(SocialType.APPLE);
                          }),
                    ),
                    const SizedBox(height: 8),
                    LoginButton(
                        key: const Key(TestNameKey.googleLogin),
                        filename: 'social_login_google',
                        onTap: () {
                          controller!.login(SocialType.GOOGLE);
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
