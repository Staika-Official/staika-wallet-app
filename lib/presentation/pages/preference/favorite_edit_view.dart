import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/preference/favorite_address_edit_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/09/02
/// Time: 6:24 오후
class FavoriteEditView extends BaseViewWidget<FavoriteAddressEditController> {
  FavoriteEditView({Key? key, required SendModel model}) : super(key: key, controller: FavoriteAddressEditController(model), useDefaultContainer: false);

  @override
  Widget buildChildWidget(FavoriteAddressEditController? controller) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.5),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 36,
              child: Builder(builder: (context) {
                return SizedBox(
                  width: context.width,
                  height: 20,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Text(
                        Lang.current.edit,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 20 / 16,
                          letterSpacing: -0.5,
                          color: Colors.white,
                        ),
                      ),
                      Positioned(
                        right: 20,
                        child: InkWell(
                          onTap: () {
                            Get.back();
                          },
                          child: SizedBox(
                            child: SvgPicture.asset('assets/images/icons/icon_close_white.svg', width: 30, height: 30),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
            Container(
              clipBehavior: Clip.none,
              margin: const EdgeInsets.only(top: 75),
              height: double.infinity,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                color: Colors.white,
              ),
              child: SafeArea(
                child: Obx(() {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20, top: 50),
                        child: Text(
                          Lang.current.enter_address_and_favourite_name,
                          textAlign: TextAlign.start,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            height: 16 / 18,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 20, top: 18, right: 20),
                        child: TextField(
                          cursorColor: Colors.black,
                          controller: controller!.addressController,
                          onChanged: (text) => controller.addressUpdateText(text),
                          maxLines: 2,
                          minLines: 2,
                          decoration: InputDecoration(
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Color(0xffE7E7E7),
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Color(0xffE7E7E7),
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            hintText: Lang.current.wallet_address,
                            hintStyle: const TextStyle(
                              color: Color(0xffcfcfcf),
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              height: 1,
                              letterSpacing: -0.5,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 18,
                            ),
                          ),
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            height: 1,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                        child: TextField(
                          cursorColor: Colors.black,
                          controller: controller.favoriteNameController,
                          onChanged: (text) => controller.favoriteNameUpdateText(text),
                          decoration: InputDecoration(
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Color(0xffE7E7E7),
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Color(0xffE7E7E7),
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            hintText: "즐겨찾기명",
                            hintStyle: const TextStyle(
                              color: Color(0xffcfcfcf),
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              height: 1,
                              letterSpacing: -0.5,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 18,
                            ),
                          ),
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            height: 1,
                          ),
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        padding: controller.isKeyboardVisible.value ? EdgeInsets.zero : const EdgeInsets.all(15),
                        child: MaterialButton(
                          height: 60,
                          elevation: 0,
                          color: Colors.black,
                          disabledColor: const Color(0xffe8e8e8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              controller.isKeyboardVisible.value ? 0 : 15,
                            ),
                          ),
                          onPressed: controller.isValid.isTrue
                              ? () {
                                  controller.editToFavourite();
                                }
                              : null,
                          child: Text(
                            Lang.current.confirm,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
