import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart' as SvgProvider;
import 'package:staika_app/presentation/manager/user/edit_profile_controller.dart';

class EditProfile extends BaseViewWidget<EditProfileController> {
  final ImagePicker _picker = ImagePicker();

  EditProfile({Key? key}) : super(key: key, controller: EditProfileController(), disableSafeArea: true);

  Widget setAppbarTitleChildWidget(EditProfileController? controller) {
    return Center(
      child: Text(
        '프로필 수정',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.black,
        ),
      ),
    );
  }

  @override
  Widget buildChildWidget(EditProfileController? controller) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: <Widget>[
          Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(
                width: double.infinity,
                // height: context.height * 0.25,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Center(
                      child: Padding(
                        padding: EdgeInsets.only(top: 20),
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
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      child: Obx(() {
                        return TextField(
                          onChanged: (nickName) => controller!.updateNickName(nickName),
                          cursorColor: Colors.black,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            height: 1,
                            fontWeight: FontWeight.w500,
                          ),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 10,
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xffA5A5A5),
                                width: 1,
                                style: BorderStyle.solid,
                              ),
                            ),
                            border: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xffA5A5A5),
                                width: 1,
                                style: BorderStyle.solid,
                              ),
                            ),
                            counter: Center(
                              child: RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    color: Color(0xffa8a8a8),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    height: 20 / 12,
                                    letterSpacing: -0.5,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: controller!.nickname.value.length.toString(),
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 13,
                                      ),
                                    ),
                                    TextSpan(
                                      text: ' / ',
                                    ),
                                    TextSpan(text: controller.maxNickNameLength.toString()),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          maxLength: controller.maxNickNameLength,
                        );
                      }),
                    )
                  ],
                ),
              ),
              // Expanded(
              //   child: Container(
              //     color: Colors.white,
              //   ),
              // ),
            ],
          ),
          Expanded(
            child: Container(
              color: Colors.white,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Obx(() {
                  return Container(
                    width: double.infinity,
                    padding: controller!.isKeyboardVisible.value ? EdgeInsets.zero : EdgeInsets.symmetric(horizontal: 15),
                    child: MaterialButton(
                      height: 60,
                      elevation: 0,
                      color: Colors.black,
                      disabledColor: const Color(0xffe8e8e8),
                      shape: RoundedRectangleBorder(
                        borderRadius: controller!.isKeyboardVisible.value
                            ? BorderRadius.zero
                            : BorderRadius.all(
                                Radius.circular(13),
                              ),
                      ),
                      onPressed: () => {Get.back()},
                      child: Text(
                        '확인',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
