import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/components/default_container.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart' as SvgProvider;

class MyPage extends StatelessWidget {
  final ImagePicker _picker = ImagePicker();
  MyPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultContainer(
      disableSafeArea: true,
      titleChild: const Center(
        child: Text(
          '계정 정보',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.black,
          ),
        ),
      ),
      backgroundColor: const Color(0xffF6F7F7),
      child: Column(
        children: <Widget>[
          SizedBox(
            width: double.infinity,
            height: context.height * 0.25,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Center(
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: <Widget>[
                      const CircleAvatar(
                        maxRadius: 35.0,
                        foregroundImage: NetworkImage('https://picsum.photos/80/80'),
                      ),
                      InkWell(
                        onTap: () async => await _picker.pickImage(source: ImageSource.gallery),
                        child: const CircleAvatar(
                          maxRadius: 10.0,
                          foregroundImage: SvgProvider.Svg('assets/images/icons/icon_camera.svg'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 16.0,
                ),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[
                  const Text(
                    '나는야 박춘복',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(50),
                    onTap: () => Get.toNamed(Routes.editProfile),
                    child: SvgPicture.asset('assets/images/icons/icon_edit.svg'),
                  ),
                ]),
              ],
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  ListTile(
                    title: Padding(
                      padding: const EdgeInsets.only(left: 8.0, right: 8.0, bottom: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                '지갑주소',
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color.fromARGB(255, 58, 58, 58)),
                              ),
                              TextButton.icon(
                                onPressed: () {},
                                icon: SvgPicture.asset('assets/images/icons/icon_copy.svg'),
                                label: const Text(
                                  '주소복사',
                                  style: TextStyle(fontSize: 14, color: Color.fromARGB(255, 168, 168, 168), fontWeight: FontWeight.w500),
                                ),
                              ),
                            ],
                          ),
                          const Text(
                            'SKQJSJFJSKALJVJAJDKGJAJDGKSGJDJ',
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.end,
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color.fromARGB(255, 168, 168, 168)),
                          ),
                        ],
                      ),
                    ),
                    onTap: () {},
                  ),
                  const Divider(
                    height: 2,
                    thickness: 2,
                    color: Color(0xffF2F3F5),
                  ),
                  ListTile(
                    title: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          const Text(
                            'SNS로그인',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color.fromARGB(255, 58, 58, 58)),
                          ),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: const <Widget>[
                                Text(
                                  '카카오',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color.fromARGB(255, 168, 168, 168)),
                                ),
                                SizedBox(
                                  width: 8.0,
                                ),
                                Text(
                                  'GOOGLE',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color.fromARGB(255, 168, 168, 168)),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    onTap: () {},
                  ),
                  const Divider(
                    height: 2,
                    thickness: 2,
                    color: Color.fromARGB(255, 242, 243, 245),
                  ),
                  ListTile(
                    title: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const <Widget>[
                          Text(
                            '이메일 주소',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color.fromARGB(255, 58, 58, 58)),
                          ),
                          Text(
                            'dodocap@eztechfin.co.kr',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color.fromARGB(255, 168, 168, 168)),
                          ),
                        ],
                      ),
                    ),
                    onTap: () {},
                  ),
                  const Divider(
                    height: 12,
                    thickness: 12,
                    color: Color(0xffF6F7F7),
                  ),
                  ListTile(
                    title: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        '탈퇴하기',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color.fromARGB(255, 58, 58, 58)),
                      ),
                    ),
                    trailing: SvgPicture.asset('assets/images/icons/icon_chevron_right_grey.svg'),
                    onTap: () {
                      Get.toNamed(Routes.withdrawAccount);
                    },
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
