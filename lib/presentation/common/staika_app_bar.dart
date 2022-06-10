import 'package:flutter/material.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 10:47 오전

class StaikaAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;

  const StaikaAppBar({Key? key, this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title,
      iconTheme: const IconThemeData(color: Colors.black),
      backgroundColor: Colors.white,
      shadowColor: Colors.transparent,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(50);
}
