import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:staika_app/core/helpers.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/nft/nft_item_detail_controller.dart';

Widget showConfirmSelectionNftDialog({required NftItemDetailController controller, required VoidCallback onCancel, required VoidCallback onConfirm}) {
  return Wrap(
    children: <Widget>[
      SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 44),
              child: Text(
                Lang.current.nft_transfer_confirm_title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF7B7B7B),
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  height: 0.05,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 22),
              child: Text(
                removeSerialNumberString(controller.nftItem.value!.json!.name!),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.40,
                ),
              ),
            ),
            Container(
              width: 98,
              height: 98,
              margin: const EdgeInsets.only(top: 16),
              padding: const EdgeInsets.all(12),
              clipBehavior: Clip.antiAlias,
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  side: const BorderSide(width: 1, color: Color(0xFFD7D7D7)),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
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
            Container(
              margin: const EdgeInsets.only(top: 20, left: 50, right: 50),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xfff7f8fa),
                borderRadius: BorderRadius.circular(15.0),
              ),
              child: Text(
                controller.getPriorityRecipientType(controller.sendModel.value),
                style: const TextStyle(
                  color: Color(0xFF010101),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 28),
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    Lang.current.estimated_transaction_fee,
                    style: TextStyle(
                      color: controller.hasInsufficientBalance.value ? const Color(0xFFE70000) : const Color(0xFF7B7B7B),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${controller.estimatedFeeInfo.value.uiAmountString} SOL',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: controller.hasInsufficientBalance.value ? const Color(0xFFE70000) : const Color(0xFF7B7B7B),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Visibility(
              visible: controller.hasInsufficientBalance.value,
              child: Padding(
                padding: const EdgeInsets.only(top: 18),
                child: Text(
                  Lang.current.insufficient_sol_balance,
                  style: const TextStyle(
                    color: Color(0xFFF50000),
                    fontSize: 12,
                    fontFamily: 'Pretendard',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: 20, right: controller.hasInsufficientBalance.value ? 20 : 48, top: 20),
              child: Text(
                Lang.current.transfer_irreversible,
                style: const TextStyle(fontSize: 12, color: Color.fromARGB(255, 163, 163, 163)),
                textAlign: TextAlign.start,
              ),
            ),
          ],
        ),
      ),
      Column(
        children: [
          Container(
            margin: const EdgeInsets.only(left: 15, right: 15, top: 26),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: MaterialButton(
                    height: 60,
                    elevation: 0,
                    color: const Color.fromARGB(255, 240, 240, 240),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(10),
                      ),
                    ),
                    onPressed: onCancel,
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
                  flex: 4,
                  child: MaterialButton(
                    height: 60,
                    elevation: 0,
                    color: Colors.black,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(10),
                      ),
                    ),
                    disabledColor: const Color(0xFFD1D1D1),
                    onPressed: controller.hasInsufficientBalance.value ? null : onConfirm,
                    child: Text(
                      Lang.current.send,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      )
    ],
  );
}
