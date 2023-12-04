import 'dart:io';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/preference/favorite_tab_controller.dart';
import 'package:staika_app/presentation/pages/preference/favorite_address_input_view.dart';
import 'package:staika_app/presentation/pages/preference/favorite_search_member_component.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/09/02
/// Time: 11:21 오전
class FavoriteTabView extends BaseViewWidget<FavoriteTabController> {
  FavoriteTabView({Key? key}) : super(key: key, useDefaultContainer: false, controller: FavoriteTabController());

  @override
  Widget buildChildWidget(FavoriteTabController? controller) {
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
                        Lang.current.favourite,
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
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 12, left: 20, right: 20),
                    child: DefaultTabController(
                      length: 2,
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xfff0f0f0),
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        child: TabBar(
                          controller: controller!.tabController,
                          splashBorderRadius: BorderRadius.circular(25.0),
                          dividerColor: Colors.transparent,
                          indicatorSize: TabBarIndicatorSize.tab,
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
                          indicator: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25.0),
                            boxShadow: const [
                              BoxShadow(
                                offset: Offset(1, 2),
                                blurRadius: 4,
                                spreadRadius: 0,
                                color: Color.fromRGBO(0, 0, 0, 0.05),
                              ),
                            ],
                          ),
                          labelColor: Colors.black,
                          unselectedLabelColor: const Color(0xffA5A5A5),
                          labelStyle: const TextStyle(fontSize: 18),
                          tabs: [
                            Tab(
                              child: AutoSizeText(
                                Lang.current.search_member,
                                minFontSize: 10,
                                maxLines: 1,
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  height: Platform.isAndroid ? 1 : 1.5,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ),
                            Tab(
                              child: AutoSizeText(
                                Lang.current.enter_address,
                                minFontSize: 10,
                                maxLines: 1,
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  height: Platform.isAndroid ? 1 : 1.5,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: controller.tabController,
                      children: [
                        FavoriteSearchMemberComponent(),
                        FavoriteAddressInputView(),
                      ],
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
