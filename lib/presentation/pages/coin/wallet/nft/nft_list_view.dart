import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/helpers.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/nft/nft_list_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/02
/// Time: 6:41 오후
class NftListView extends BaseViewWidget<NftListController> {
  NftListView({Key? key}) : super(key: key, controller: NftListController());

  @override
  Widget setAppbarTitleChildWidget(NftListController? controller) {
    return Text(
      Lang.current.nft_collectable,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 16,
        height: 18 / 16,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  @override
  Widget setAppbarTrailingChildWidget(NftListController? controller) {
    return GestureDetector(
      onTap: () => Get.toNamed(Routes.coinReceive),
      child: SizedBox(
        width: 24,
        height: 24,
        child: Center(
          child: Image.asset('assets/images/icons/icon_qr_black.png'),
        ),
      ),
    );
  }

  @override
  Widget buildChildWidget(NftListController? controller) {
    controller!;
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(top: 16),
      child: Obx(() {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    Lang.current.total_nft_count(controller.nftList.length),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Get.toNamed(Routes.nftTransactionsList),
                    child: Row(
                      children: [
                        Text(
                          Lang.current.transaction_history,
                          style: const TextStyle(
                            color: Color(0xff7b7b7b),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SvgPicture.asset('assets/images/ic_chevron_right.svg'),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Expanded(
              child: controller.nftList.isNotEmpty
                  ? Stack(
                      children: [
                        Positioned.fill(
                          child: RefreshIndicator(
                            onRefresh: () async {
                              controller.getNftList();
                            },
                            child: GridView.count(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                              crossAxisCount: 2,
                              crossAxisSpacing: 9,
                              mainAxisSpacing: 8,
                              childAspectRatio: 1,
                              controller: controller.getScrollController(),
                              physics: const AlwaysScrollableScrollPhysics(),
                              children: [
                                ...controller.nftList.map((nft) {
                                  return ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: const Color(0xffebecee),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: InkWell(
                                        onTap: () => Get.toNamed(Routes.nftItemDetail, arguments: {'nftItem': nft}),
                                        child: LayoutBuilder(builder: (constraints, context) {
                                          return Stack(
                                            children: [
                                              Positioned.fill(
                                                child: (nft.metadata!.properties!.files![0].type.runtimeType != bool && nft.metadata!.properties!.files![0].type.contains('svg'))
                                                    ? SvgPicture.network(
                                                        fit: BoxFit.cover,
                                                        nft.metadata!.image!,
                                                        placeholderBuilder: (BuildContext context) => const Center(child: SizedBox.square(dimension: 40, child: CircularProgressIndicator())),
                                                      )
                                                    : CachedNetworkImage(
                                                        imageUrl: nft.metadata!.image!,
                                                        fit: BoxFit.cover,
                                                      ),
                                              ),
                                              Positioned(
                                                top: 12,
                                                right: 12,
                                                child: Container(
                                                  width: 26,
                                                  height: 26,
                                                  padding: const EdgeInsets.all(4),
                                                  clipBehavior: Clip.antiAlias,
                                                  decoration: ShapeDecoration(
                                                    color: Colors.white.withOpacity(0.8),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(23),
                                                    ),
                                                  ),
                                                  child: Image.asset('assets/images/icons/icon_arrow_top_right.png'),
                                                ),
                                              ),
                                              Positioned(
                                                bottom: 0,
                                                left: 0,
                                                child: ConstrainedBox(
                                                  constraints: BoxConstraints(
                                                    maxWidth: context.maxWidth * 0.9,
                                                  ),
                                                  child: Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                                    margin: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
                                                    clipBehavior: Clip.antiAlias,
                                                    decoration: ShapeDecoration(
                                                      color: Colors.white.withOpacity(0.8),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(23),
                                                      ),
                                                    ),
                                                    child: Text(
                                                      removeSerialNumberString(nft.metadata!.name!),
                                                      overflow: TextOverflow.ellipsis,
                                                      style: const TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 12,
                                                        fontFamily: 'Pretendard',
                                                        fontWeight: FontWeight.w500,
                                                        letterSpacing: -0.50,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        }),
                                      ),
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 10,
                          right: 6,
                          child: AnimatedOpacity(
                            opacity: controller.isShowToTopButton.value ? 1 : 0,
                            duration: const Duration(milliseconds: 500),
                            child: IconButton(
                              onPressed: () => controller.topClickButton(),
                              icon: Image.asset(
                                'assets/images/ic_top.png',
                                fit: BoxFit.fill,
                                width: 45,
                                height: 45,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  : LayoutBuilder(builder: (context, constraints) {
                      return RefreshIndicator(
                        onRefresh: () async {
                          controller.getNftList();
                        },
                        child: SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          child: SizedBox(
                            height: constraints.maxHeight,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 200),
                                child: Center(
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
                                      Padding(
                                        padding: const EdgeInsets.only(top: 16),
                                        child: Text(
                                          Lang.current.no_nfts,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            color: Color(0xFF7B7B7B),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
            ),
          ],
        );
      }),
    );
  }
}
