import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/helpers.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/confirm_selection_nft_dialog.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/nft/nft_item_detail_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/02
/// Time: 6:41 오후
class NftItemDetailView extends BaseViewWidget<NftItemDetailController> {
  NftItemDetailView({Key? key}) : super(key: key, controller: NftItemDetailController());

  EdgeInsets NftDescriptionPadding = const EdgeInsets.symmetric(horizontal: 16, vertical: 8);

  Decoration NftBoxDecoration = BoxDecoration(
    color: const Color(0xFFF4F4F4),
    borderRadius: BorderRadius.circular(10),
  );

  @override
  Widget setAppbarTitleChildWidget(NftItemDetailController? controller) {
    return Obx(() {
      return Text(
        controller?.nftItem.value != null ? removeSerialNumberString(controller!.nftItem.value!.json!.name!) : '',
        style: const TextStyle(
          color: Colors.black,
          fontSize: 16,
          height: 18 / 16,
          fontWeight: FontWeight.w500,
        ),
      );
    });
  }

  @override
  Widget buildChildWidget(NftItemDetailController? controller) {
    controller!;

    controller.addStreamSubscription('isTrigger', controller.triggerSendDialog.listen((isTriggered) {
      if (isTriggered) {
        // double height = getContext().size!.height * 0.8;
        showBottom(
          isDismissible: false,
          enableDrag: false,
          // height: height,
          isScrollControlled: true,
          contentsWidget: showConfirmSelectionNftDialog(
              controller: controller,
              onCancel: () {
                Get.back();
                controller.triggerSendDialog.value = false;
              },
              onConfirm: () {
                if (controller.isConnectedToNetwork) {
                  controller.next();
                } else {
                  showSnackBar(contentText: Lang.current.check_internet);
                }
              }),
        );
      }
    }));

    return Stack(
      children: [
        Positioned.fill(
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Obx(() {
                return controller.nftItem.value != null
                    ? Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
                            child: LayoutBuilder(
                              builder: (context, constraints) {
                                return SizedBox(
                                  width: constraints.maxWidth,
                                  height: constraints.maxWidth,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: (controller.nftItem.value!.json!.properties!.files![0].type.runtimeType != bool && controller.nftItem.value!.json!.properties!.files![0].type.contains('svg'))
                                        ? SvgPicture.network(
                                            fit: BoxFit.cover,
                                            controller.nftItem.value!.json!.image!,
                                            placeholderBuilder: (BuildContext context) => const Center(child: SizedBox.square(dimension: 40, child: CircularProgressIndicator())),
                                          )
                                        : CachedNetworkImage(
                                            imageUrl: controller.nftItem.value!.json!.image!,
                                            fit: BoxFit.cover,
                                          ),
                                  ),
                                );
                              }
                            ),
                          ),
                          // if (controller.nftItem.value!.json!.name != null)
                          //   Container(
                          //     width: double.infinity,
                          //     margin: const EdgeInsets.only(left: 16, top: 16, right: 16),
                          //     padding: NftDescriptionPadding,
                          //     decoration: NftBoxDecoration,
                          //     child: Column(
                          //       crossAxisAlignment: CrossAxisAlignment.start,
                          //       children: [
                          //         Padding(
                          //           padding: const EdgeInsets.symmetric(vertical: 8.0),
                          //           child: Text(
                          //             Lang.current.nft_description,
                          //             style: const TextStyle(
                          //               color: Color(0xFF161616),
                          //               fontSize: 16,
                          //               fontFamily: 'Pretendard',
                          //               fontWeight: FontWeight.w500,
                          //             ),
                          //           ),
                          //         ),
                          //         Text(
                          //           controller.nftItem.value!.json!.name!,
                          //           style: const TextStyle(
                          //             color: Color(0xFF8A8A8A),
                          //             fontSize: 16,
                          //             fontFamily: 'Pretendard',
                          //             fontWeight: FontWeight.w500,
                          //           ),
                          //         ),
                          //       ],
                          //     ),
                          //   ),
                          if (controller.nftItem.value!.json?.attributes != null && controller.nftItem.value!.json!.attributes!.length > 0)
                            Container(
                              width: double.infinity,
                              margin: const EdgeInsets.only(left: 16, right: 16),
                              padding: NftDescriptionPadding,
                              decoration: NftBoxDecoration,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ...controller.nftItem.value!.json!.attributes!.map(
                                    (attribute) => Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            // controller.getAttributeName(attribute.traitType ?? ''),
                                            attribute.traitType ?? '',
                                            style: const TextStyle(
                                              color: Color(0xFF161616),
                                              fontSize: 16,
                                              fontFamily: 'Pretendard',
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          ConstrainedBox(
                                            constraints: BoxConstraints(maxWidth: getContext().width * 0.55),
                                            child: Text(
                                              '${attribute.value}',
                                              style: const TextStyle(
                                                color: Color(0xFF8A8A8A),
                                                fontSize: 16,
                                                height: 1.4,
                                                fontFamily: 'Pretendard',
                                                fontWeight: FontWeight.w500,
                                              ),
                                              textAlign: TextAlign.right,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          if (controller.nftItem.value!.json!.collection != null)
                            Container(
                              width: double.infinity,
                              margin: EdgeInsets.only(left: 16, right: 16, bottom: 90, top: controller.nftItem.value!.json?.attributes != null ? 12 : 0),
                              padding: NftDescriptionPadding,
                              decoration: NftBoxDecoration,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          Lang.current.collection,
                                          style: const TextStyle(
                                            color: Color(0xFF161616),
                                            fontSize: 16,
                                            fontFamily: 'Pretendard',
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          controller.nftItem.value!.json!.collection!.family!,
                                          style: const TextStyle(
                                            color: Color(0xFF8A8A8A),
                                            fontSize: 16,
                                            fontFamily: 'Pretendard',
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                        ],
                      )
                    : const SizedBox();
              }),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          child: Container(
            width: getContext().width,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            color: Colors.white,
            child: ElevatedButton(
              onPressed: () {
                controller.moveToSend();
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(133, 55),
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
              ),
              child: Text(
                Lang.current.send,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
