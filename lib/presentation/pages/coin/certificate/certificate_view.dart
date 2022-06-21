// ignore_for_file: avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/common/staika_app_bar.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_main_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 6:02 오후
class CertificateView extends StatelessWidget {
  const CertificateView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.black),
        backgroundColor: Colors.white,
        shadowColor: Colors.transparent,
        leading: const SizedBox(),
        actions: [
          Container(
            width: 24,
            height: 24,
            margin: const EdgeInsets.only(right: 15),
            child: InkWell(
              onTap: () => Get.back(),
              child: SvgPicture.asset(
                fit: BoxFit.fitWidth,
                'assets/images/icons/icon_close.svg',
              ),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 12,
            child: Container(
              color: Colors.white,
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 149,
                        height: 149,
                        margin: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border:
                              Border.all(color: const Color.fromARGB(255, 225, 225, 225), width: 1),
                        ),
                      ),
                      const SizedBox(
                        height: 33,
                      ),
                      const Text(
                        '본인인증이 필요합니다',
                        style: TextStyle(color: Colors.black, fontSize: 26),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      const Text('코인을 보내기 위해서는\n 본인인증이 필요하여\n 인증페이지로 이동합니다.',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                          textAlign: TextAlign.center),
                    ],
                  )
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 55),
                        primary: Colors.black,
                      ),
                      onPressed: () {
                        Get.to(() => const SendMainView());
                      },
                      child: const Text(
                        '확인',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
