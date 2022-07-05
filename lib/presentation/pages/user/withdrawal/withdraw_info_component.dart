import 'package:flutter/material.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';

class WithdrawInfo extends StatelessWidget {
  const WithdrawInfo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageHeaderTitle('가지고 계신 코인을\n모두 소진한 후 탈퇴가 가능합니다.'),
        Padding(
          padding: const EdgeInsets.only(
            top: 120,
            left: 20,
            right: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '코인 별 잔여 잔고는 아래와 같습니다.',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              const Divider(
                color: Color(0xffe7e7e7),
                height: 40,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(18),
                                child: Image.network("https://picsum.photos/18/18"),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 6),
                                child: Text(
                                  '비트코인',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    height: 1,
                                  ),
                                ),
                              )
                            ],
                          ),
                          const Text(
                            '0.00001 BTC',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              height: 1,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
