import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/presentation/components/text_with_midellipsis.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';

Widget showConfirmSelectionDialog({required SendModel? selectedSendModel, String? platformName, required VoidCallback onCancel, required VoidCallback onConfirm}) {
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
                SizedBox(
                  width: 64,
                  height: 64,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(64),
                    child: selectedSendModel?.profileImageUrl != null && selectedSendModel!.profileImageUrl.isNotEmpty && selectedSendModel.profileImageUrl.startsWith('http')
                        ? CachedNetworkImage(
                            imageUrl: selectedSendModel.profileImageUrl,
                            placeholder: (context, url) => const CircularProgressIndicator(),
                            errorWidget: (context, url, error) => const Icon(Icons.error),
                            fit: BoxFit.fill,
                          )
                        : Image.asset(
                            'assets/images/img_default_friends.png',
                          ),
                  ),
                ),
              ],
            ),
            if (selectedSendModel!.nickname != '')
              Container(
                margin: const EdgeInsets.only(top: 10, left: 20, right: 20),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(color: const Color.fromARGB(255, 239, 239, 239), borderRadius: BorderRadius.circular(15.0)),
                child: TextWithMidEllipsis(
                  selectedSendModel.whereType == WhereFromSelectMemberType.favorite || selectedSendModel.whereType == WhereFromSelectMemberType.recent
                      ? selectedSendModel.favoriteName ?? selectedSendModel.nickname
                      : selectedSendModel.nickname,
                  textAlign: TextAlign.start,
                  isFirstAndLastBold: false,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            Spacer(),
            Container(
              margin: const EdgeInsets.only(top: 30),
              child: Column(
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
                                onPressed: () {
                                  Clipboard.setData(ClipboardData(text: selectedSendModel.publicKey));
                                },
                                icon: SvgPicture.asset('assets/images/icons/icon_copy.svg'),
                                label: Text(
                                  Lang.current.copy_address,
                                  style: const TextStyle(fontSize: 14, color: Color(0xffa8a8a8), fontWeight: FontWeight.w500),
                                ),
                              ),
                              TextWithMidEllipsis(
                                selectedSendModel!.publicKey,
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
                  if (selectedSendModel.email != '')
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
                            selectedSendModel.email,
                            style: const TextStyle(
                              color: Color(0xffa8a8a8),
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (platformName != null)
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
                            platformName,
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
              child: MaterialButton(
                height: 60,
                elevation: 0,
                color: Colors.black,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(10),
                  ),
                ),
                onPressed: onConfirm,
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
