import 'dart:io';

import 'package:flutter/material.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';

class AppMaintenance extends StatefulWidget {
  const AppMaintenance({Key? key}) : super(key: key);

  @override
  State<AppMaintenance> createState() => _AppMaintenanceState();
}

class _AppMaintenanceState extends State<AppMaintenance> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return PopScope(
            canPop: false,
            child: AlertDialog(
              title: Text(Lang.current.maintenance_title),
              content: Text(Lang.current.maintenance_desc),
              actions: <Widget>[
                TextButton(
                  onPressed: () => exit(0),
                  child: Text(Lang.current.exit),
                ),
              ],
            ),
          );
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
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
      ),
    );
  }
}
