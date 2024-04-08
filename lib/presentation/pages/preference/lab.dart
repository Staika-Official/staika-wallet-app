import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/components/default_container.dart';
import 'package:staika_app/presentation/pages/preference/index.dart';

class Lab extends StatelessWidget {
  const Lab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultContainer(
      titleChild: Text('실험실'),
      child: Column(
        children: [
          SectionBox(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                PreferenceItem(
                  title: '비밀키 인코딩 검증',
                  onTap: () => Get.toNamed(Routes.decodeSecretKey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
