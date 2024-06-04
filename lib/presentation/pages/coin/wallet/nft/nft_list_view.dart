import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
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
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Obx(() {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    Lang.current.total_nft_count(controller.nftList.length),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextButton(
                    style: ButtonStyle(
                      overlayColor: WidgetStateColor.transparent,
                    ),
                    onPressed: () => Get.toNamed(Routes.nftTransactionsList),
                    child: Row(
                      children: [
                        Text(
                          Lang.current.transaction_history,
                          style: TextStyle(color: Color(0xffA5A5A5)),
                        ),
                        Icon(
                          Icons.chevron_right,
                          color: Color(0xffA5A5A5),
                          fill: 0.5,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            controller.nftList.length > 0
                ? Expanded(
                    child: GridView.count(
                      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      crossAxisCount: 2,
                      crossAxisSpacing: 9,
                      mainAxisSpacing: 8,
                      childAspectRatio: 1,
                      children: [
                        ...controller.nftList.map((nft) {
                          return Ink(
                            child: InkWell(
                              onTap: () => Get.toNamed(Routes.nftItemDetail, arguments: {'nftItem': nft}),
                              child: LayoutBuilder(builder: (constraints, context) {
                                return Stack(
                                  children: [
                                    Positioned.fill(
                                      child: CachedNetworkImage(imageUrl: nft.metadata!.image!),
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
                                      child: Container(
                                        width: context.maxWidth * 0.7,
                                        height: 24,
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                        clipBehavior: Clip.antiAlias,
                                        decoration: ShapeDecoration(
                                          color: Colors.white.withOpacity(0.8),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(23),
                                          ),
                                        ),
                                        child: Text(
                                          nft.metadata!.name!,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 12,
                                            fontFamily: 'Pretendard',
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: -0.50,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }),
                            ),
                          );
                        }),
                      ],
                    ),
                  )
                : Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 200),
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
                              padding: EdgeInsets.only(top: 16),
                              child: Text(
                                Lang.current.no_nfts,
                                textAlign: TextAlign.center,
                                style: TextStyle(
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
          ],
        );
      }),
    );
  }
}
