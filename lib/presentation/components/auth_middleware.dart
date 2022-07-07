import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/services.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/06
/// Time: 1:43 오후
/// Routes.init 시 먼저호출되는 middleware
class AuthMiddleware extends GetMiddleware {

  @override
  RouteSettings? redirect(String? route) {
    switch (AuthService.to.socialType.value) {
      case SocialType.TEST:
      case SocialType.EMPTY:
        return null;
      case SocialType.KAKAO:
      case SocialType.GOOGLE:
      case SocialType.APPLE:
        final SignInStep step =
            SignInStep.values.where((element) => element == AuthService.to.signInStep.value).first;
        if (step.name == SignInStep.init.name) {
          return null;
        }
        print('asdf= ${step.name}');
        return RouteSettings(name: step.name);
    }
  }
}
