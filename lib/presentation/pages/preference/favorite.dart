import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/mixin/send_list_tile_mixin.dart';
import 'package:staika_app/presentation/manager/preference/favorite_controller.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_member_component.dart';

class Favourite extends BaseViewWidget<FavouriteController> with SendListTileMixin {

  Favourite({Key? key}) : super(key: key, controller: FavouriteController());

  // void showAddFavourite(FavouriteController controller) {
  //   controller.resetForm();
  //   Get.bottomSheet(
  //     isScrollControlled: true,
  //     Obx(() {
  //       return Stack(
  //         children: [
  //           Positioned(
  //             top: 60,
  //             child: SizedBox(
  //               width: MediaQuery.of(getContext()).size.width,
  //               height: 20,
  //               child: Stack(
  //                 alignment: Alignment.center,
  //                 children: [
  //                   const Text(
  //                     '즐겨찾기',
  //                     textAlign: TextAlign.center,
  //                     style: TextStyle(
  //                       fontSize: 16,
  //                       height: 20 / 16,
  //                       letterSpacing: -0.5,
  //                       color: Colors.white,
  //                     ),
  //                   ),
  //                   Positioned(
  //                     right: 20,
  //                     child: InkWell(
  //                       onTap: () {
  //                         Get.back();
  //                         controller.getFavoriteList();
  //                       },
  //                       child: SizedBox(
  //                         child: SvgPicture.asset('assets/images/icons/icon_close_white.svg'),
  //                       ),
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //           Container(
  //             clipBehavior: Clip.none,
  //             margin: const EdgeInsets.only(top: 100),
  //             height: double.infinity,
  //             decoration: const BoxDecoration(
  //               borderRadius: BorderRadius.only(
  //                 topLeft: Radius.circular(20),
  //                 topRight: Radius.circular(20),
  //               ),
  //               color: Colors.white,
  //             ),
  //             child: SafeArea(
  //               child: Column(
  //                 mainAxisSize: MainAxisSize.min,
  //                 children: [
  //                   Padding(
  //                     padding: const EdgeInsets.only(top: 12, left: 20, right: 20),
  //                     child: DefaultTabController(
  //                       initialIndex: controller.activeTabIndex.value,
  //                       length: 2,
  //                       child: Container(
  //                         height: 48,
  //                         decoration: BoxDecoration(
  //                           color: const Color(0xfff0f0f0),
  //                           borderRadius: BorderRadius.circular(30.0),
  //                         ),
  //                         child: TabBar(
  //                           controller: controller.tabController,
  //                           onTap: (index) => controller.switchTab(index),
  //                           splashBorderRadius: BorderRadius.circular(25.0),
  //                           padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
  //                           indicator: BoxDecoration(
  //                             color: Colors.white,
  //                             borderRadius: BorderRadius.circular(25.0),
  //                             boxShadow: const [
  //                               BoxShadow(
  //                                 offset: Offset(1, 2),
  //                                 blurRadius: 4,
  //                                 spreadRadius: 0,
  //                                 color: Color.fromRGBO(0, 0, 0, 0.05),
  //                               ),
  //                             ],
  //                           ),
  //                           labelColor: Colors.black,
  //                           unselectedLabelColor: const Color(0xffA5A5A5),
  //                           labelStyle: const TextStyle(fontSize: 18),
  //                           tabs: [
  //                             Tab(
  //                               child: Text(
  //                                 '회원 검색',
  //                                 style: TextStyle(
  //                                   fontWeight: FontWeight.w500,
  //                                   fontSize: 16,
  //                                   height: Platform.isAndroid ? 1 : 1.5,
  //                                   letterSpacing: -0.5,
  //                                 ),
  //                               ),
  //                             ),
  //                             Tab(
  //                               child: Text(
  //                                 '주소 입력',
  //                                 style: TextStyle(
  //                                   fontWeight: FontWeight.w500,
  //                                   fontSize: 16,
  //                                   height: Platform.isAndroid ? 1 : 1.5,
  //                                   letterSpacing: -0.5,
  //                                 ),
  //                               ),
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                     ),
  //                   ),
  //                   controller.activeTabIndex.value == 0
  //                       ? Expanded(
  //                           child: Column(
  //                             crossAxisAlignment: CrossAxisAlignment.start,
  //                             children: [
  //                               Container(
  //                                 margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
  //                                 child: Column(
  //                                   crossAxisAlignment: CrossAxisAlignment.stretch,
  //                                   children: [
  //                                     const Text(
  //                                       '사용자',
  //                                       style: TextStyle(fontSize: 12, color: Colors.grey),
  //                                     ),
  //                                     TextField(
  //                                       cursorColor: Colors.black,
  //                                       textInputAction: TextInputAction.search,
  //                                       onSubmitted: (value) => controller.searchMember(errorMessage: (message) => showSnackbar(contentText: message, bottom: 20)),
  //                                       controller: controller.searchEditingController,
  //                                       onChanged: (text) => controller.updateText(text, controller.searchKeyword),
  //                                       decoration: InputDecoration(
  //                                         prefixIcon: const Icon(Icons.search, color: Color.fromARGB(255, 207, 207, 207)),
  //                                         suffixIcon: Obx(() {
  //                                           return Visibility(
  //                                             visible: controller.searchKeyword.isNotEmpty,
  //                                             child: CircleIconButton(
  //                                               onPressed: () => controller.clearText(),
  //                                             ),
  //                                           );
  //                                         }),
  //                                         hintText: '사용자를 입력해주세요',
  //                                         hintStyle: const TextStyle(
  //                                           color: Color(0xffcfcfcf),
  //                                           fontSize: 20,
  //                                           fontWeight: FontWeight.w500,
  //                                           height: 1,
  //                                           letterSpacing: -0.5,
  //                                         ),
  //                                         border: const UnderlineInputBorder(
  //                                           borderSide: BorderSide(
  //                                             color: Color(0xffcfcfcf),
  //                                             width: 2,
  //                                             style: BorderStyle.solid,
  //                                           ),
  //                                         ),
  //                                         focusedBorder: const UnderlineInputBorder(
  //                                           borderSide: BorderSide(
  //                                             color: Color(0xff7b7b7b),
  //                                           ),
  //                                         ),
  //                                       ),
  //                                     ),
  //                                   ],
  //                                 ),
  //                               ),
  //                               Expanded(
  //                                 child: Container(
  //                                   margin: const EdgeInsets.symmetric(vertical: 20),
  //                                   child: Scrollbar(
  //                                     controller: controller.getScrollController(),
  //                                     child: ListView.builder(
  //                                         controller: controller.getScrollController(),
  //                                         scrollDirection: Axis.vertical,
  //                                         itemCount: controller.searchList.length,
  //                                         itemBuilder: (context, index) => getRecentWidget(
  //                                               item: controller.searchList[index],
  //                                               imp: controller,
  //                                               onClick: () => controller.selectMember(controller.searchList[index]),
  //                                               // onClickFavorite: () => controller.customFavouriteAction(controller.searchList[index], 'SEARCH'),
  //                                             )),
  //                                   ),
  //                                 ),
  //                               ),
  //                             ],
  //                           ),
  //                         )
  //                       : Expanded(
  //                           child: Column(
  //                             mainAxisSize: MainAxisSize.min,
  //                             children: [
  //                               const Padding(
  //                                 padding: EdgeInsets.only(left: 20, right: 20, top: 30),
  //                                 child: Text(
  //                                   '주소와 즐겨찾기명을 입력해 주세요',
  //                                   textAlign: TextAlign.start,
  //                                   style: TextStyle(
  //                                     color: Colors.black,
  //                                     fontSize: 18,
  //                                     fontWeight: FontWeight.w500,
  //                                     height: 16 / 18,
  //                                   ),
  //                                 ),
  //                               ),
  //                               Padding(
  //                                 padding: const EdgeInsets.only(left: 20, top: 18, right: 20),
  //                                 child: TextField(
  //                                   cursorColor: Colors.black,
  //                                   controller: controller.addressController,
  //                                   onChanged: (text) => controller.updateText(text, controller.walletAddress),
  //                                   maxLines: 2,
  //                                   minLines: 2,
  //                                   decoration: InputDecoration(
  //                                     focusedBorder: OutlineInputBorder(
  //                                       borderSide: const BorderSide(
  //                                         color: Color(0xffE7E7E7),
  //                                         width: 2,
  //                                       ),
  //                                       borderRadius: BorderRadius.circular(10),
  //                                     ),
  //                                     enabledBorder: OutlineInputBorder(
  //                                       borderSide: const BorderSide(
  //                                         color: Color(0xffE7E7E7),
  //                                         width: 2,
  //                                       ),
  //                                       borderRadius: BorderRadius.circular(10),
  //                                     ),
  //                                     hintText: "지갑주소",
  //                                     hintStyle: const TextStyle(
  //                                       color: Color(0xffcfcfcf),
  //                                       fontSize: 20,
  //                                       fontWeight: FontWeight.w500,
  //                                       height: 1,
  //                                       letterSpacing: -0.5,
  //                                     ),
  //                                     contentPadding: const EdgeInsets.symmetric(
  //                                       horizontal: 15,
  //                                       vertical: 18,
  //                                     ),
  //                                   ),
  //                                   style: const TextStyle(
  //                                     color: Colors.black,
  //                                     fontSize: 20,
  //                                     fontWeight: FontWeight.w500,
  //                                     height: 1,
  //                                   ),
  //                                 ),
  //                               ),
  //                               Padding(
  //                                 padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
  //                                 child: TextField(
  //                                   cursorColor: Colors.black,
  //                                   controller: controller.favouriteNameController,
  //                                   onChanged: (text) => controller.updateText(text, controller.favouriteName),
  //                                   decoration: InputDecoration(
  //                                     focusedBorder: OutlineInputBorder(
  //                                       borderSide: const BorderSide(
  //                                         color: Color(0xffE7E7E7),
  //                                         width: 2,
  //                                       ),
  //                                       borderRadius: BorderRadius.circular(10),
  //                                     ),
  //                                     enabledBorder: OutlineInputBorder(
  //                                       borderSide: const BorderSide(
  //                                         color: Color(0xffE7E7E7),
  //                                         width: 2,
  //                                       ),
  //                                       borderRadius: BorderRadius.circular(10),
  //                                     ),
  //                                     hintText: "즐겨찾기명",
  //                                     hintStyle: const TextStyle(
  //                                       color: Color(0xffcfcfcf),
  //                                       fontSize: 20,
  //                                       fontWeight: FontWeight.w500,
  //                                       height: 1,
  //                                       letterSpacing: -0.5,
  //                                     ),
  //                                     contentPadding: const EdgeInsets.symmetric(
  //                                       horizontal: 15,
  //                                       vertical: 18,
  //                                     ),
  //                                   ),
  //                                   style: const TextStyle(
  //                                     color: Colors.black,
  //                                     fontSize: 20,
  //                                     fontWeight: FontWeight.w500,
  //                                     height: 1,
  //                                   ),
  //                                 ),
  //                               ),
  //                             ],
  //                           ),
  //                         ),
  //                   controller.activeTabIndex.value == 0
  //                       ? Container()
  //                       : Container(
  //                           width: double.infinity,
  //                           padding: controller.isKeyboardVisible.value ? EdgeInsets.zero : const EdgeInsets.all(15),
  //                           child: MaterialButton(
  //                             height: 60,
  //                             elevation: 0,
  //                             color: Colors.black,
  //                             disabledColor: const Color(0xffe8e8e8),
  //                             shape: RoundedRectangleBorder(
  //                               borderRadius: BorderRadius.circular(
  //                                 controller.isKeyboardVisible.value ? 0 : 15,
  //                               ),
  //                             ),
  //                             onPressed: () {
  //                               controller.addToFavourite();
  //                             },
  //                             child: const Text(
  //                               '확인',
  //                               style: TextStyle(
  //                                 color: Colors.white,
  //                                 fontWeight: FontWeight.w500,
  //                                 fontSize: 16,
  //                               ),
  //                             ),
  //                           ),
  //                         ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ],
  //       );
  //     }),
  //   );
  // }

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
      // onTap: () => showAddFavourite(controller!),
      onTap: () => controller!.addFavoriteView(getContext()),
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
    return Container(
      child: Obx(
        () => Stack(
          children: <Widget>[
            ListView.builder(
              physics: const ClampingScrollPhysics(),
              scrollDirection: Axis.vertical,
              itemCount: controller!.friends.length,
              itemBuilder: (context, index) => getRecentWidget(
                item: controller.friends[index],
                imp: controller,
                onClick: () => controller.selectMember(controller.friends[index]),
                // onClickFavorite: () => controller.customFavouriteAction(controller.friends[index], 'FRIENDS'),
              ),
            ),
            Visibility(
              visible: controller.friends.isEmpty,
              child: Column(
                children: <Widget>[
                  Container(
                    width: 90,
                    height: 90,
                    alignment: Alignment.center,
                    margin: const EdgeInsets.only(top: 70),
                    child: Image.asset('assets/images/ic_bookmark.png'),
                  ),
                  const Center(
                    child: Text(
                      '자주쓰는 주소를 즐겨찾기에 등록해보세요 ',
                      style: TextStyle(fontSize: 18, color: Color.fromARGB(255, 165, 165, 165)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
