import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/default_container.dart';
import 'package:staika_app/presentation/pages/preference/favourite_controller.dart';

class Favourite extends StatelessWidget {
  FavouriteController controller = Get.put(FavouriteController());

  Favourite({Key? key}) : super(key: key);

  bool isEmpty = true;

  void showAddFavourite() {
    Get.bottomSheet(
      isDismissible: false,
      isScrollControlled: true,
      Container(
        margin: EdgeInsets.only(top: 100),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(30),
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
                          hintStyle: TextStyle(
                            color: Color(0xffcfcfcf),
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            height: 1,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 18,
                          ),
                        ),
                        style: TextStyle(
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
                          hintStyle: TextStyle(
                            color: Color(0xffcfcfcf),
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            height: 1,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 18,
                          ),
                        ),
                        style: TextStyle(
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
              SizedBox(
                width: double.infinity,
                child: MaterialButton(
                  height: 60,
                  elevation: 0,
                  color: Colors.black,
                  disabledColor: const Color(0xffe8e8e8),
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultContainer(
      titleChild: const Text(
        '즐겨찾기',
        style: TextStyle(
          color: Colors.black,
          height: 18 / 16,
          fontWeight: FontWeight.w500,
          fontSize: 16,
        ),
      ),
      trailingChild: InkWell(
        onTap: () => showAddFavourite(),
        child: Row(
          children: [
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
      ),
      child: isEmpty
          ? SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      top: 95,
                      bottom: 10,
                    ),
                    child: SvgPicture.asset('assets/images/icons/icon_favourite_empty.svg'),
                  ),
                  Text(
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
              children: [FavouriteListItem(controller: controller)],
            ),
    );
  }
}

class FavouriteListItem extends StatelessWidget {
  const FavouriteListItem({
    Key? key,
    required this.controller,
  }) : super(key: key);

  final FavouriteController controller;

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
                children: [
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
                    padding: const EdgeInsets.only(top: 6),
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
            onTap: () => controller.toggleFavourite(),
            child: Obx(() {
              return SvgPicture.asset(controller.favourite.value ? 'assets/images/icons/icon_star_active.svg' : 'assets/images/icons/icon_star_inactive.svg');
            }),
          )
        ],
      ),
    );
  }
}
