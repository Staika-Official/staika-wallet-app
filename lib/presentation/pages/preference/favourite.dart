import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/preference/favourite_controller.dart';

class Favourite extends BaseViewWidget<FavouriteController> {
  Favourite({Key? key}) : super(key: key, controller: FavouriteController());

  bool isEmpty = false;

  void showAddFavourite(FavouriteController controller) {
    Get.bottomSheet(
      isScrollControlled: true,
      Obx(() {
        return Container(
          margin: controller.isKeyboardVisible.value ? const EdgeInsets.only(top: 100) : EdgeInsets.zero,
          height: controller.isKeyboardVisible.value ? double.infinity : 440,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            color: Colors.white,
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(30),
                        child: Text(
                          '닉네임과 주소를 입력해 주세요',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            height: 16 / 18,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: TextField(
                          autofocus: true,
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
                            hintText: "닉네임",
                            hintStyle: const TextStyle(
                              color: Color(0xffcfcfcf),
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              height: 1,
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
                        padding: const EdgeInsets.only(left: 20, top: 10, right: 20),
                        child: TextField(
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
                            hintText: "지갑주소",
                            hintStyle: const TextStyle(
                              color: Color(0xffcfcfcf),
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              height: 1,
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
                    ],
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
                    onPressed: () {
                      Get.back();
                    },
                    child: const Text(
                      '확인',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  @override
  Widget setAppbarTitleChildWidget(FavouriteController? controller) {
    return const Text(
      '즐겨찾기',
      style: TextStyle(
        color: Colors.black,
        height: 18 / 16,
        fontWeight: FontWeight.w500,
        fontSize: 16,
      ),
    );
  }

  @override
  Widget setAppbarTrailingChildWidget(FavouriteController? controller) {
    return InkWell(
      onTap: () => showAddFavourite(controller!),
      child: Row(
        children: const [
          SizedBox(
            height: 24,
            width: 24,
            child: Icon(
              Icons.add,
              size: 12,
              color: Color(0xff7b7b7b),
            ),
          ),
          Text(
            '추가',
            style: TextStyle(
              color: Color(0xff7b7b7b),
              fontSize: 14,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.5,
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget buildChildWidget(FavouriteController? controller) {
    // TODO: implement buildChildWidget
    return isEmpty
        ? SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    top: 95,
                    bottom: 10,
                  ),
                  child: SvgPicture.asset('assets/images/icons/icon_favourite_empty.svg'),
                ),
                const Text(
                  '자주쓰는 주소를 즐겨찾기에 등록해보세요',
                  style: TextStyle(
                    color: Color(0xffa5a5a5),
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    height: 1,
                    letterSpacing: -0.5,
                  ),
                )
              ],
            ),
          )
        : Column(
            children: [FavouriteListItem(controller: controller!)],
          );
  }
}

class FavouriteListItem extends StatelessWidget {
  const FavouriteListItem({
    Key? key,
    required this.controller,
  }) : super(key: key);

  final FavouriteController controller;

  void showSnackbar() {
    Get.showSnackbar(
      GetSnackBar(
        borderRadius: 50,
        backgroundColor: const Color.fromRGBO(0, 0, 0, 0.6),
        maxWidth: 230,
        margin: const EdgeInsets.only(
          bottom: 100,
        ),
        animationDuration: const Duration(milliseconds: 200),
        duration: const Duration(seconds: 1),
        messageText: Text(
          controller.favourite.value ? '즐겨찾기가 추가되었습니다.' : '즐겨찾기가 해제 되었습니다.',
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: 16,
            height: 1,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 20,
        top: 15,
        right: 15,
        bottom: 15,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(36),
            child: Image.network(
              'https://picsum.photos/36/36',
              width: 36,
              height: 36,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    '당근이 아빠님1',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      height: 14 / 18,
                      letterSpacing: -0.5,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Text(
                      'abcd@abc.com',
                      style: TextStyle(
                        color: Color(0xffa5a5a5),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          InkWell(
            borderRadius: BorderRadius.circular(100),
            onTap: () {
              controller.toggleFavourite();
              showSnackbar();
            },
            child: Obx(() {
              return SvgPicture.asset(controller.favourite.value ? 'assets/images/icons/icon_star_active.svg' : 'assets/images/icons/icon_star_inactive.svg');
            }),
          )
        ],
      ),
    );
  }
}
