import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/manager/common/get_service.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/06
/// Time: 1:43 오후
/// Routes.init 시 먼저호출되는 middleware
class AuthMiddleware extends GetMiddleware {

  @override
  RouteSettings? redirect(String? route) {
    if(AuthService.to.hasToken.value) {
      final SignInStep step = SignInStep.values.where((element) => element == AuthService.to.sinInStep.value).first;
      if (step.name == SignInStep.init.name) {
        return null;
      }
      return RouteSettings(name: step.name );
    }
    return const RouteSettings(name: Routes.login);

  }
}
