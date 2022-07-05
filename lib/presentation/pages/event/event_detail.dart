import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/default_container.dart';

class EventDetail extends StatelessWidget {
  const EventDetail({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultContainer(
      titleChild: const Text(
        '친구 초대하고 **스타이카 받아요!',
        style: TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 20 / 16,
          letterSpacing: -0.5,
        ),
      ),
      trailingChild: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () => Share.share('https://ezhigh.co.kr', subject: '친구초대 이벤트'),
        child: SvgPicture.asset(
          fit: BoxFit.fitWidth,
          'assets/images/icons/icon_share.svg',
        ),
      ),
      child: Column(
        children: [
          const Text('친구 초대하기'),
          Padding(
            padding: const EdgeInsets.only(
              top: 20,
            ),
            child: ElevatedButton(
              key: const Key(TestNameKey.certifiedButton),
              child: const Text('초대 전 본인인증하기'),
              onPressed: () => Get.toNamed(Routes.verificationTerm),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 20,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                //TODO. 다이나믹 링크 생성!
                ElevatedButton(
                  onPressed: () => Share.share('dynamicUrl'),
                  child: const Text('코드 복사하기'),
                ),
                ElevatedButton(
                  key: const Key(TestNameKey.input),
                  onPressed: () => Get.toNamed(Routes.eventInvitation),
                  child: const Text('코드 입력하기'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
