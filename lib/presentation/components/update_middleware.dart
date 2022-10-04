import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/services.dart';

class UpdateMiddleware extends GetMiddleware{

  @override
  RouteSettings? redirect(String? route) {
    if(AuthService.to.hasUpdate || AuthService.to.isForceUpdate){
      return const RouteSettings(name: Routes.updateApp);
    }
    return null;
  }
}