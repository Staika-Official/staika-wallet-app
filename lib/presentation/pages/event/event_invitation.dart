import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/default_container.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';

class EventInvitation extends StatelessWidget {
  const EventInvitation({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultContainer(
      titleChild: const Text(
        '초대코드 입력하기',
        style: TextStyle(
          color: Colors.black,
          height: 18 / 16,
          fontWeight: FontWeight.w500,
          fontSize: 16,
        ),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PageHeaderTitle('받은 초대코드 입력하고\n친구와 나 둘 다 스카이카 받자!'),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      TextField(
                        decoration: InputDecoration(
                          hintText: '초대코드 입력',
                          hintStyle: const TextStyle(
                            color: Color(0xffcfcfcf),
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            height: 1,
                            letterSpacing: -0.5,
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color(0xffe7e7e7),
                              width: 2,
                              style: BorderStyle.solid,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 12,
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: Center(
                                    child: Container(
                                      width: 4,
                                      height: 4,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffd9d9d9),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                ),
                                const Text(
                                  '초대 코드는 한번만 입력할 수 있습니다.',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xffa4a4a4),
                                  ),
                                ),
                              ],
                            ),
                            const Divider(height: 10, color: Colors.transparent),
                            Row(
                              children: [
                                SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: Center(
                                    child: Container(
                                      width: 4,
                                      height: 4,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffd9d9d9),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                ),
                                const Text(
                                  '회원가입 3일 이내에 입력을 해야 유효합니다.',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xffa4a4a4),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                width: double.infinity,
                child: const MaterialButton(
                  height: 60,
                  elevation: 0,
                  color: Colors.black,
                  disabledColor: Color(0xffe8e8e8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(13),
                    ),
                  ),
                  onPressed: null,
                  child: Text(
                    '초대코드 입력',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ),
              )
            ],
          ),
          Positioned(
            left: 0,
            bottom: 90,
            child: LayoutBuilder(
              builder: (context, constraints) => SizedBox(
                width: context.width,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: const Color(0xffeeeeee),
                          width: 1,
                          style: BorderStyle.solid,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color.fromRGBO(0, 0, 0, 0.05),
                            offset: Offset(1, 2),
                            spreadRadius: 2,
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/icons/icon_staika.png',
                            width: 40,
                            height: 40,
                          ),
                          const Divider(
                            color: Colors.transparent,
                            height: 20,
                          ),
                          RichText(
                            textAlign: TextAlign.center,
                            text: const TextSpan(
                              style: TextStyle(
                                color: Color(0xff838383),
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.5,
                                fontSize: 16,
                                height: 22 / 16,
                              ),
                              children: [
                                TextSpan(
                                  text: '초대코드 입력이 완료되었습니다.\n',
                                ),
                                TextSpan(
                                  text: '획득하신 보상은 ',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                TextSpan(
                                  text: '15 STIK',
                                ),
                                TextSpan(
                                  text: ' 입니다.',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
