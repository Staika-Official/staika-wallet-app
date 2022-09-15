import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/mixin/certificate_mixin.dart';
import 'package:staika_app/presentation/components/text_with_midellipsis.dart';
import 'package:staika_app/presentation/manager/coin/wallet/detail/wallet_detail_list_controller.dart';
import 'package:staika_app/presentation/pages/coin/wallet/receive/wallet_receive_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/02
/// Time: 6:41 오후
class WalletDetailView extends BaseViewWidget<WalletDetailListController> with CertificateMixIn {
  WalletDetailView({Key? key}) : super(key: key, controller: WalletDetailListController(), useDefaultContainer: false);

  @override
  Widget buildChildWidget(WalletDetailListController? controller) {
    controller!;
    return Scaffold(
      body: Obx(() {
        return Stack(
          children: [
            Container(
              color: Colors.white,
              child: RefreshIndicator(
                onRefresh: () => controller.getDetailList(),
                child: CustomScrollView(
                  controller: controller.getScrollController(),
                  slivers: <Widget>[
                    SliverAppBar(
                      expandedHeight: 260,
                      toolbarHeight: 44,
                      floating: false,
                      pinned: true,
                      backgroundColor: Colors.white,
                      automaticallyImplyLeading: false,
                      elevation: 0,
                      titleSpacing: 0,
                      title: Row(
                        children: [
                          SizedBox(
                            width: 44,
                            height: 44,
                            child: InkWell(
                              key: const Key(TestNameKey.backButton),
                              borderRadius: const BorderRadius.all(Radius.circular(44)),
                              onTap: () => Get.back(),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SvgPicture.asset(
                                  fit: BoxFit.contain,
                                  'assets/images/icons/icon_chevron_left_black.svg',
                                  width: 22,
                                  height: 22,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(right: 5),
                                  width: 20,
                                  height: 20,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: CachedNetworkImage(
                                      imageUrl: controller.logoUrl.value,
                                      placeholder: (context, url) => const CircularProgressIndicator(),
                                      errorWidget: (context, url, error) => const Icon(Icons.error),
                                    ),
                                  ),
                                ),
                                Text(
                                  controller.tokenName.value,
                                  style: const TextStyle(fontSize: 18, color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            width: 44,
                          )
                        ],
                      ),
                      flexibleSpace: FlexibleSpaceBar(
                        centerTitle: true,
                        background: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  controller.onePriceUI.value,
                                  style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 142, 142, 142)),
                                ),
                                Text(
                                  ' ${controller.increaseValue.value}',
                                  style: TextStyle(fontSize: 14, color: controller.increaseColor.value),
                                )
                              ],
                            ),
                            Text(controller.marketCapDateTimeUI.value, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                            const SizedBox(
                              height: 22,
                            ),
                            Text('${controller.amountUI.value} ${controller.symbol.value}', style: const TextStyle(fontSize: 30, color: Colors.black)),
                            Text(
                              '≈ ${controller.priceUI.value}',
                              style: const TextStyle(fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                            ),
                            const SizedBox(
                              height: 25,
                            ),
                            Container(
                              margin: const EdgeInsets.only(left: 15, right: 15),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        minimumSize: const Size(133, 55),
                                        primary: const Color.fromARGB(255, 240, 240, 240),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        elevation: 0,
                                      ),
                                      onPressed: () {
                                        Get.to(() => WalletReceive());
                                      },
                                      child: const Text(
                                        '받기',
                                        style: TextStyle(color: Colors.black),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Expanded(
                                    flex: 4,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        minimumSize: const Size(133, 55),
                                        primary: Colors.black,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        elevation: 0,
                                      ),
                                      onPressed: () {
                                        Get.toNamed(Routes.coinSend); //본인인증 개발 되기 전까지 임시로 전송페이지로 이동

                                        // 본인인증 개발 되기 전까지 임시 주석 처리
                                        // controller.isCertifiedCheck(
                                        //   (isCertified) {
                                        //     if (isCertified) {
                                        //       Get.toNamed(Routes.coinSend);
                                        //       return;
                                        //     }
                                        //     showBottom(
                                        //         height: getContext().size!.height * 0.5,
                                        //         contentsWidget: certificateBottomWidget(controller));
                                        //   },
                                        // );
                                      },
                                      child: const Text(
                                        '보내기',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            const SizedBox(
                              child: Divider(
                                color: Color(0xfff6f7f7),
                                thickness: 8.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    controller.list.isNotEmpty
                        ? SliverFixedExtentList(
                            delegate: SliverChildBuilderDelegate(
                              childCount: controller.list.length,
                              (context, index) {
                                return InkWell(
                                  onTap: () {
                                    Get.toNamed(Routes.webView, arguments: {'url': controller.list[index].solScanUrl});
                                  },
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      Row(
                                        children: [
                                          const SizedBox(
                                            width: 20,
                                          ),
                                          Image.asset(
                                            controller.list[index].transactionType.imagePath,
                                            width: 18,
                                            height: 18,
                                          ),
                                          const SizedBox(
                                            width: 6,
                                          ),
                                          Text(controller.list[index].transactionType.text),
                                          Expanded(
                                            flex: 1,
                                            child: Container(
                                              margin: const EdgeInsets.only(right: 20),
                                              child: Text(
                                                '${controller.list[index].transactionAmountUI} ${controller.list[index].source.tokenInfo.symbol}',
                                                textAlign: TextAlign.end,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 5),
                                        child: Row(

                                          children: [
                                            const SizedBox(
                                              width: 46,
                                            ),
                                            Text(
                                              controller.list[index].timestamp,
                                              style: const TextStyle(color: Color.fromARGB(255, 165, 165, 165), fontSize: 12),
                                            ),
                                            Expanded(
                                              child: Padding(
                                                padding: const EdgeInsets.only(right: 20),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.end,
                                                  children: [
                                                    Visibility(
                                                      visible: controller.isTransactionIng(controller.list[index].transactionTypeUI),
                                                      child: Container(
                                                        height: 4,
                                                        width: 4,
                                                        margin: const EdgeInsets.only(left: 2, right: 2),
                                                        decoration: BoxDecoration(
                                                          color: const Color.fromARGB(255, 241, 0, 0),
                                                          borderRadius: BorderRadius.circular(25.0),
                                                        ),
                                                      ),
                                                    ),
                                                    Text(
                                                      controller.list[index].transactionTypeUI,
                                                      style: TextStyle(color: controller.transactionColor(controller.list[index].transactionTypeUI), fontSize: 12),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        children: [
                                          const SizedBox(
                                            width: 46,
                                          ),
                                          Visibility(
                                            visible: controller.list[index].nickNameUI.isNotEmpty,
                                            child: Text(
                                              controller.list[index].nickNameUI,
                                              style: const TextStyle(color: Color.fromARGB(255, 165, 165, 165), fontSize: 12),
                                            ),
                                          ),
                                          Visibility(
                                            visible: controller.list[index].nickNameUI.isNotEmpty,
                                            child: Container(
                                              height: 4,
                                              width: 4,
                                              margin: const EdgeInsets.only(left: 6, right: 6),
                                              decoration: BoxDecoration(
                                                color: Colors.grey[200],
                                                borderRadius: BorderRadius.circular(25.0),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Padding(
                                              padding: const EdgeInsets.only(right: 20),
                                              child: TextWithMidEllipsis(
                                                controller.list[index].publicKeyUI.length < 10 ? 'UNKNOWN' : controller.list[index].publicKeyUI,
                                                textAlign: TextAlign.start,
                                                style: const TextStyle(color: Color.fromARGB(255, 165, 165, 165), fontSize: 12),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Container(
                                              alignment: Alignment.centerRight,
                                              margin: const EdgeInsets.symmetric(horizontal: 20),
                                              child: Image.asset(
                                                'assets/images/ic_arrow_more.png',
                                                width: 18,
                                                height: 18,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Divider(),
                                    ],
                                  ),
                                );
                              },
                            ),
                            itemExtent: 130,
                          )
                        : SliverFillRemaining(
                            hasScrollBody: false,
                            child: Container(
                              color: Colors.white,
                              child: Stack(
                                children: [
                                  Positioned(
                                    left: getContext().width / 2 - 66.5,
                                    top: getContext().height / 2 - (280),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          width: 91,
                                          height: 91,
                                          decoration: BoxDecoration(
                                            color: const Color(0xfff5f5f5),
                                            borderRadius: BorderRadius.circular(46),
                                          ),
                                          child: Center(
                                            child: SvgPicture.asset('assets/images/ic_no_history.svg'),
                                          ),
                                        ),
                                        const Padding(
                                          padding: EdgeInsets.only(top: 10),
                                          child: Text(
                                            '거래내역이 없습니다.',
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              color: Color(0xff7b7b7b),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                  ],
                ),
              ),
            ),
            Container(
                height: double.infinity,
                alignment: Alignment.bottomRight,
                margin: const EdgeInsets.only(right: 20, bottom: 20),
                child: AnimatedOpacity(
                  opacity: controller.showTopButton.value ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 500),
                  child: IconButton(onPressed: () => controller.topClickButton(), icon: Image.asset('assets/images/ic_top.png')),
                )),
          ],
        );
      }),
    );
  }
}
