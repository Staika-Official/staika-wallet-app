import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/social_type.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/manager/user/login_controller.dart';


class Login extends StatelessWidget {
  const Login({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final LoginController _loginController = Get.put(LoginController());
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: <Widget>[
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children:  <Widget>[
                  CircleAvatar(
                    minRadius: 55.0,
                    child: Text('STIK'),
                  ),
                  SizedBox(
                    height: 10.0,
                  ),
                  InkWell(
                    key: const Key(TestNameKey.skipOnboard),
                    onTap: () {
                      _loginController.login(SocialType.TEST);
                      Get.toNamed(Routes.joinOnboard);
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
                    LoginButton(key: const Key(TestNameKey.kakaoLogin) ,filename: 'social_login_kakao', onTap: () {
                      _loginController.login(SocialType.KAKAO).then((value) => value ? Get.toNamed(Routes.joinOnboard) : '');
                    }),
                    const SizedBox(height: 8),
                    LoginButton(key: const Key(TestNameKey.appleLogin), filename: 'social_login_apple', onTap: () {
                      _loginController.login(SocialType.APPLE).then((value) => value ? Get.toNamed(Routes.joinOnboard) : '');
                    }),
                    const SizedBox(height: 8),
                    LoginButton(key: const Key(TestNameKey.googleLogin), filename: 'social_login_google', onTap: () {
                      _loginController.login(SocialType.GOOGLE).then((value) => value ? Get.toNamed(Routes.joinOnboard) : '');
                    }),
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