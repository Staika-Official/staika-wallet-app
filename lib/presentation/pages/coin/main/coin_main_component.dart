import 'package:animate_do/animate_do.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/wallet_info_model.dart';
import 'package:staika_app/presentation/common/number_format.dart';
import 'package:staika_app/presentation/components/mixin/base_view_mixin.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/main/coin_main_component_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/02
/// Time: 6:24 오후
class CoinComponent extends StatelessWidget with BaseViewMixin {
  final controller = Get.put(CoinComponentController());

  CoinComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    baseViewMixinInit(context, controller);

    return Scaffold(
      backgroundColor: const Color(0xffF6F7F7),
      body: RefreshIndicator(
        onRefresh: () => controller.getWallets(isReloading: true),
        child: SizedBox(
          height: double.infinity,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: <Widget>[
                Stack(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 24),
                      height: 70,
                      width: 70,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          colors: [
                            Color(0xffff960b),
                            Color(0xffffc90b),
                          ],
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(70 / 2)),
                      ),
                      child: Container(
                        margin: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Obx(() {
                      return Container(
                        margin: const EdgeInsets.only(top: 29, left: 5),
                        height: 60,
                        width: 60,
                        alignment: Alignment.topCenter,
                        child: CircleAvatar(
                          radius: 35,
                          backgroundColor: Colors.white,
                          foregroundImage: controller.user.value.profileImageUrl.isNotEmpty
                              ? CachedNetworkImageProvider(
                                  controller.user.value.profileImageUrl,
                                )
                              : const AssetImage(
                                  'assets/images/img_default_friends.png',
                                ) as ImageProvider,
                        ),
                      );
                    }),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                Obx(() {
                  return Text(
                    controller.user.value.id == 0
                        ? ''
                        : controller.user.value.nickname == '' || controller.user.value.nickname == controller.user.value.email
                            ? controller.user.value.email.substring(0, controller.user.value.email.indexOf('@'))
                            : controller.user.value.nickname,
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  );
                }),
                const SizedBox(
                  height: 11,
                ),
                Obx(() {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '${controller.currencyString.value} ${controller.currentSumPriceUI}',
                        style: const TextStyle(fontSize: 26),
                      ),
                      const SizedBox(
                        width: 12,
                      ),
                    ],
                  );
                }),
                const SizedBox(
                  height: 29,
                ),
                Obx(() {
                  return GestureDetector(
                    onTapDown: (detail) {
                      controller.scale.value = 0.97;
                    },
                    onTapUp: (detail) {
                      controller.scale.value = 1;
                    },
                    onTapCancel: () {
                      controller.scale.value = 1;
                    },
                    onTap: () => controller.toMoveToNft(),
                    child: AnimatedScale(
                      scale: controller.scale.value,
                      duration: Duration(milliseconds: 100),
                      child: Container(
                        width: 250,
                        height: 65,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(35),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x19000000),
                              blurRadius: 12,
                              offset: Offset(2, 4),
                              spreadRadius: 0,
                            )
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              margin: const EdgeInsets.only(right: 10),
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF0F0F0),
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  fit: BoxFit.contain,
                                  'assets/images/icons/icon_nft_hexagon.svg',
                                  width: 25,
                                  height: 28,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                Lang.current.nft_collectable,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontFamily: 'Pretendard',
                                  fontWeight: FontWeight.w500,
                                  height: 0.06,
                                  letterSpacing: -0.50,
                                ),
                              ),
                            ),
                            Container(
                              width: 28,
                              height: 28,
                              margin: EdgeInsets.all(6),
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(23),
                              ),
                              child: Center(
                                child: Center(
                                  child: SvgPicture.asset(
                                    fit: BoxFit.contain,
                                    'assets/images/icons/icon_nft_out.svg',
                                    width: 18,
                                    height: 18,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(
                  height: 23,
                ),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  height: 22,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 9),
                    child: GestureDetector(
                      onTap: () {
                        controller.setSwitchValue(!controller.isKRW.value);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Spin(
                            spins: 0.5,
                            duration: const Duration(milliseconds: 500),
                            animate: false,
                            manualTrigger: true,
                            controller: (con) {
                              controller.switchAnimation.value = con;
                            },
                            child: SizedBox(
                              height: 14,
                              child: Image.asset('assets/images/ic_switch.png'),
                            ),
                          ),
                          Obx(() {
                            return Container(
                              margin: const EdgeInsets.only(left: 3),
                              child: Text(
                                controller.isKRW.value ? 'KRW' : 'USD',
                                textAlign: TextAlign.end,
                                style: const TextStyle(fontSize: 12, color: Color.fromARGB(255, 165, 165, 165), fontWeight: FontWeight.w500),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 12,
                ),
                Obx(() {
                  return Column(
                    children: <Widget>[
                      ...controller.walletList.map((wallet) => _getWalletItemWidget(controller, wallet)),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _getWalletItemWidget(CoinComponentController controller, WalletInfoModel wallet) {
    final int index = controller.walletList.indexOf(wallet);
    return FadeInUp(
      delay: Duration(milliseconds: 250 * (index + 1)),
      // opacity: controller.startAnimation.value ? 1.0 : 0.0,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.1),
              offset: Offset(0, 4),
              blurRadius: 12,
            ),
          ],
        ),
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 12),
        child: ListTile(
          onTap: () {
            controller.next(wallet);
          },
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: SizedBox(
            height: 90,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Stack(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(right: 11),
                          width: 36,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: wallet.logoUrl != null && wallet.logoUrl!.startsWith('http')
                                ? CachedNetworkImage(
                                    imageUrl: wallet.logoUrl!,
                                    placeholder: (context, url) => const CircularProgressIndicator(),
                                    errorWidget: (context, url, error) => const Icon(Icons.error),
                                  )
                                : const SizedBox(),
                          ),
                        ),
                        //TODO implement isNew
                        // Visibility(
                        //   visible: wallet.isNew,
                        //   child: SizedBox(
                        //     width: 36,
                        //     child: Container(
                        //         margin: const EdgeInsets.only(left: 20),
                        //         width: 10,
                        //         height: 10,
                        //         decoration: BoxDecoration(
                        //           color: wallet.isNew ? Colors.red : Colors.transparent,
                        //           shape: BoxShape.circle,
                        //         )),
                        //   ),
                        // ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          wallet.name!,
                          style: const TextStyle(fontSize: 16),
                        ),
                        wallet.quotes != null && wallet.quotes!.isNotEmpty
                            ? Row(
                                children: [
                                  Text(
                                    '${controller.getPercentageChange(wallet)}%${controller.getUpDownCaret(wallet)}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: controller.getColor(wallet),
                                    ),
                                  ),
                                ],
                              )
                            : const Text('-', style: TextStyle(fontSize: 10, color: Color.fromARGB(255, 165, 165, 165))),
                      ],
                    ),
                  ],
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: AutoSizeText(
                              NumberFormatUtil.removeTrailingZero(wallet.uiAmountString!),
                              maxLines: 1,
                              minFontSize: 8,
                              textAlign: TextAlign.end,
                              style: const TextStyle(fontSize: 20),
                            ),
                          ),
                          const SizedBox(
                            width: 2,
                          ),
                          Text(wallet.symbol!, style: const TextStyle(fontSize: 14)),
                        ],
                      ),
                      Text(
                        controller.getWalletValue(wallet),
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
