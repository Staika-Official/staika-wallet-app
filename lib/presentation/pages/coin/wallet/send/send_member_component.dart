import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/mixin/search_member_mixin.dart';
import 'package:staika_app/presentation/components/mixin/send_list_tile_mixin.dart';
import 'package:staika_app/presentation/components/text_with_midellipsis.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_member_component_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 6:49 오후
class SendMemberComponent extends BaseViewWidget<SendMemberComponentController> with SearchMemberMixin, SendListTileMixin {
  SendMemberComponent({Key? key}) : super(key: key, controller: SendMemberComponentController(), useDefaultContainer: false);

  @override
  Widget buildChildWidget(SendMemberComponentController? controller) {
    // return searchMemberUI(
    //   controller!,
    //   (errorMsg) => showSnackBar(contentText: errorMsg, bottom: 20),
    //   (context, index) => getRecentWidget(
    //     item: controller.friends[index],
    //     imp: controller,
    //     onClick: () => controller.selectMember(controller.friends[index]),
    //   ),
    // );

    controller!.addStreamSubscription('isTrigger', controller.isShowConfirmSelection.listen((isTrue) {
      if (isTrue) {
        var height = getContext().size!.height;
        showBottom(height: height, contentsWidget: _bottomSheetWidget());
      }
    }));

    return searchMembersByPlatformUI(
      controller!,
      (errorMsg) => showSnackBar(contentText: errorMsg, bottom: 20),
    );
  }

  Widget _bottomSheetWidget() {
    return Column(
      children: <Widget>[
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  Lang.current.confirm_recipient,
                  style: const TextStyle(fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Obx(() {
                    return SizedBox(
                      width: 64,
                      height: 64,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(64),
                        child: controller!.selectedSendModel.value?.profileImageUrl != null &&
                                controller!.selectedSendModel.value!.profileImageUrl.isNotEmpty &&
                                controller!.selectedSendModel.value!.profileImageUrl.startsWith('http')
                            ? CachedNetworkImage(
                                imageUrl: controller!.selectedSendModel.value!.profileImageUrl,
                                placeholder: (context, url) => const CircularProgressIndicator(),
                                errorWidget: (context, url, error) => const Icon(Icons.error),
                              )
                            : Image.asset(
                                'assets/images/img_default_friends.png',
                              ),
                      ),
                    );
                  }),
                ],
              ),
              Obx(() {
                return Container(
                  margin: const EdgeInsets.only(top: 10, left: 20, right: 20),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(color: const Color.fromARGB(255, 239, 239, 239), borderRadius: BorderRadius.circular(15.0)),
                  child: TextWithMidEllipsis(
                    controller!.selectedSendModel.value!.nickname,
                    textAlign: TextAlign.start,
                    isFirstAndLastBold: false,
                    style: const TextStyle(fontSize: 16),
                  ),
                );
              }),
              Container(
                margin: const EdgeInsets.only(top: 50),
                child: Obx(
                  () => Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              Lang.current.wallet_address,
                              style: const TextStyle(
                                color: Color(0xff3A3A3A),
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  TextButton.icon(
                                    onPressed: () => controller!.copyWalletAddress(),
                                    icon: SvgPicture.asset('assets/images/icons/icon_copy.svg'),
                                    label: Text(
                                      Lang.current.copy_address,
                                      style: const TextStyle(fontSize: 14, color: Color(0xffa8a8a8), fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                  TextWithMidEllipsis(
                                    controller!.selectedSendModel.value!.publicKey,
                                    style: const TextStyle(
                                      color: Color(0xffa8a8a8),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          border: Border.symmetric(
                            horizontal: BorderSide(
                              color: Color(0xffF2F3F5),
                              width: 1,
                            ),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              Lang.current.email_address,
                              style: const TextStyle(
                                color: Color(0xff3A3A3A),
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              controller!.selectedSendModel.value!.email,
                              style: const TextStyle(
                                color: Color(0xffa8a8a8),
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              Lang.current.platform,
                              style: const TextStyle(
                                color: Color(0xff3A3A3A),
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              controller!.getClientName(controller!.selectedSendModel.value!.platform!),
                              style: const TextStyle(
                                color: Color(0xffa8a8a8),
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 15, right: 15, top: 30),
          child: Row(
            children: [
              Expanded(
                child: MaterialButton(
                  height: 60,
                  elevation: 0,
                  color: Color.fromARGB(255, 240, 240, 240),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    controller!.isShowConfirmSelection.value = false;
                    Get.back();
                  },
                  child: Text(
                    Lang.current.cancel,
                    style: const TextStyle(color: Colors.black),
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: MaterialButton(
                  height: 60,
                  elevation: 0,
                  color: Colors.black,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    controller!.isShowConfirmSelection.value = false;
                    Get.back();
                    controller!.confirmSelection();
                  },
                  child: Text(
                    Lang.current.next,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}
