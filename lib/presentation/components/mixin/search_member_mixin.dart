import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/text_with_midellipsis.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_member_component_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/09/02
/// Time: 1:44 오후
mixin SearchMemberMixin {
  Widget searchMemberUI(SendMemberComponentController controller, Function(String errorMsg) errorFunc, IndexedWidgetBuilder indexedWidgetBuilder) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                Lang.current.member,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              TextField(
                cursorColor: Colors.black,
                textInputAction: TextInputAction.search,
                onSubmitted: (value) => controller.searchMember(
                    isDone: true,
                    error: (errorMsg) {
                      errorFunc(errorMsg);
                      // showSnackbar(contentText: errorMsg, bottom: 20);
                    }),
                controller: controller.textEditingController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search, color: Color.fromARGB(255, 207, 207, 207)),
                  suffixIcon: Obx(() {
                    return Visibility(
                      visible: controller.searchKeyword.isNotEmpty,
                      child: CircleIconButton(
                        onPressed: () => controller.clearText(),
                      ),
                    );
                  }),
                  hintText: Lang.current.enter_user,
                  hintStyle: const TextStyle(
                    color: Color(0xffcfcfcf),
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    height: 1,
                    letterSpacing: -0.5,
                  ),
                  border: const UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xffcfcfcf),
                      width: 2,
                      style: BorderStyle.solid,
                    ),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xff7b7b7b),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Obx(
            () => Stack(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 20),
                  child: Scrollbar(
                    controller: controller.getScrollController(),
                    child: ListView.builder(
                      controller: controller.getScrollController(),
                      scrollDirection: Axis.vertical,
                      itemCount: controller.friends.length,
                      itemBuilder: indexedWidgetBuilder,
                    ),
                  ),
                ),
                Visibility(
                  visible: controller.friends.isEmpty && controller.textEditingController.text.isNotEmpty,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Container(
                        width: 58,
                        height: 58,
                        alignment: Alignment.center,
                        margin: const EdgeInsets.only(top: 100),
                        child: Image.asset('assets/images/ic_exclamation.png'),
                      ),
                      Center(
                        child: Container(
                          margin: const EdgeInsets.only(top: 10),
                          child: Text(
                            Lang.current.no_search_result,
                            style: const TextStyle(fontSize: 18, color: Color.fromARGB(255, 165, 165, 165)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget searchMembersByPlatformUI(SendMemberComponentController controller, Function(String errorMsg) errorFunc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                Lang.current.member,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              TextField(
                cursorColor: Colors.black,
                textInputAction: TextInputAction.search,
                onSubmitted: (value) => controller.searchMember(
                    isDone: true,
                    error: (errorMsg) {
                      errorFunc(errorMsg);
                      // showSnackbar(contentText: errorMsg, bottom: 20);
                    }),
                controller: controller.textEditingController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search, color: Color.fromARGB(255, 207, 207, 207)),
                  suffixIcon: Obx(() {
                    return Visibility(
                      visible: controller.searchKeyword.isNotEmpty,
                      child: CircleIconButton(
                        onPressed: () => controller.clearText(),
                      ),
                    );
                  }),
                  hintText: Lang.current.enter_user,
                  hintStyle: const TextStyle(
                    color: Color(0xffcfcfcf),
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    height: 1,
                    letterSpacing: -0.5,
                  ),
                  border: const UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xffcfcfcf),
                      width: 2,
                      style: BorderStyle.solid,
                    ),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xff7b7b7b),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Obx(
            () => Stack(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 20),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        ...controller.platformUsers
                            .map((element) => Padding(
                                  padding: const EdgeInsets.only(top: 20),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (element.userInfos!.isNotEmpty)
                                        Padding(
                                          padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
                                          child: Text(
                                            controller.getClientName(element.clientId),
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              letterSpacing: -0.5,
                                              color: Color(0xffa5a5a5),
                                            ),
                                          ),
                                        ),
                                      ...element.userInfos!
                                          .map((user) => ListTile(
                                                onTap: () => controller.selectMemberFromSearch(element.clientId, user),
                                                leading: SizedBox(
                                                  width: 36,
                                                  height: 36,
                                                  child: CircleAvatar(
                                                    radius: 36,
                                                    backgroundColor: Colors.white,
                                                    foregroundImage: user.profileImageUrl.isNotEmpty && user.profileImageUrl.startsWith('http')
                                                        ? CachedNetworkImageProvider(
                                                            user.profileImageUrl,
                                                          )
                                                        : const AssetImage(
                                                            'assets/images/img_default_friends.png',
                                                          ) as ImageProvider,
                                                  ),
                                                ),
                                                horizontalTitleGap: 0,
                                                visualDensity: const VisualDensity(horizontal: 0),
                                                title: Padding(
                                                  padding: const EdgeInsets.only(left: 10),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        user.nickname,
                                                        overflow: TextOverflow.ellipsis,
                                                        style: const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 16,
                                                          fontWeight: FontWeight.w500,
                                                          letterSpacing: -0.5,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: const EdgeInsets.only(top: 6),
                                                        child: TextWithMidEllipsis(
                                                          textAlign: TextAlign.start,
                                                          user.email,
                                                          style: const TextStyle(
                                                            color: Color(0xffa5a5a5),
                                                            fontSize: 14,
                                                            fontWeight: FontWeight.w500,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                trailing: SizedBox(
                                                  width: 30,
                                                  height: 30,
                                                  // margin: const EdgeInsets.only(left: 20),
                                                  child: InkWell(
                                                    borderRadius: BorderRadius.circular(24),
                                                    onTap: () => controller.selectFavoriteFromSearch(user),
                                                    child: SizedBox(
                                                      width: 30,
                                                      height: 30,
                                                      child: Image.asset(
                                                        user.favoriteId != null ? 'assets/images/ic_bookmark_on.png' : 'assets/images/ic_bookmark_off.png',
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ))
                                          .toList()
                                    ],
                                  ),
                                ))
                            .toList(),
                      ],
                    ),
                  ),
                ),
                Visibility(
                  visible: controller.platformUsers.expand((element) => element.userInfos!).isEmpty && controller.textEditingController.text.isNotEmpty,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Container(
                        width: 58,
                        height: 58,
                        alignment: Alignment.center,
                        margin: const EdgeInsets.only(top: 100),
                        child: Image.asset('assets/images/ic_exclamation.png'),
                      ),
                      Center(
                        child: Container(
                          margin: const EdgeInsets.only(top: 10),
                          child: Text(
                            Lang.current.no_search_result,
                            style: const TextStyle(fontSize: 18, color: Color.fromARGB(255, 165, 165, 165)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class CircleIconButton extends StatelessWidget {
  final double size;
  final GestureTapCallback onPressed;
  final IconData icon;

  const CircleIconButton({Key? key, this.size = 20.0, this.icon = Icons.clear, required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.centerRight,
          children: <Widget>[
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.grey[300]),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: Icon(
                icon,
                color: Colors.white,
                size: size * 0.6, // 60% width for icon
              ),
            )
          ],
        ),
      ),
    );
  }
}
