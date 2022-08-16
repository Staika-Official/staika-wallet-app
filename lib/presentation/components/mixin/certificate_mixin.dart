// ignore_for_file: avoid_unnecessary_containers
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/components/certificate_callback.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_main_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 6:02 오후
mixin CertificateMixIn {

  Widget certificateBottomWidget(CertificateCallBack callBack) {
    return Column(
      children: [
        Expanded(
          child: Container(
            color: Colors.white,
            width: double.infinity,
            height: double.infinity,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(
                      image: DecorationImage(image: AssetImage('assets/images/ic_lock.png')),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 20),
                    child: const Text(
                      '본인인증이 필요합니다',
                      style: TextStyle(color: Colors.black, fontSize: 26),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 15),
                    child: const Text('코인을 보내기 위해서는\n 본인인증이 필요하여\n 인증페이지로 이동합니다.',
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                        textAlign: TextAlign.center),
                  ),
                ],
              ),
            ),
          ),
        ),
        Container(
          color: Colors.white,
          height: 60,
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
                    callBack.certificateCallBack().then((value)
                    {
                      Get.back();
                      Get.toNamed(Routes.coinSend);
                    }
                    );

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
      ],
    );
  }
}
