import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/services.dart';

class MaintenanceMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    print('AuthService.to.underMaintenance ${AuthService.to.underMaintenance}');
    if (AuthService.to.underMaintenance) {
      return const RouteSettings(name: Routes.underMaintenance);
    }
    return null;
  }
}
