import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/preference/favorite_address_input_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/09/02
/// Time: 2:47 오후
class FavoriteAddressInputView extends BaseViewWidget<FavoriteAddressInputController> {
  FavoriteAddressInputView({Key? key}) : super(key: key, controller: FavoriteAddressInputController(), useDefaultContainer: false);

  @override
  Widget buildChildWidget(FavoriteAddressInputController? controller) {
    return Obx(() {
      return SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
              child: AutoSizeText(
                Lang.current.enter_address_and_favourite_name,
                minFontSize: 10,
                maxLines: 1,
                textAlign: TextAlign.start,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  height: 16 / 18,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 10, right: 20),
              child: TextField(
                cursorColor: Colors.black,
                controller: controller!.addressController,
                onChanged: (text) => controller.addressUpdateText(text),
                maxLines: 2,
                minLines: 2,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Color(0xffE7E7E7),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Color(0xffE7E7E7),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: Lang.current.wallet_address,
                  hintStyle: const TextStyle(
                    color: Color(0xffcfcfcf),
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    height: 1,
                    letterSpacing: -0.5,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 18,
                  ),
                ),
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 5),
              child: TextField(
                cursorColor: Colors.black,
                controller: controller.favoriteNameController,
                onChanged: (text) => controller.favoriteNameUpdateText(text),
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Color(0xffE7E7E7),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Color(0xffE7E7E7),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: Lang.current.favourite_name,
                  hintStyle: const TextStyle(
                    color: Color(0xffcfcfcf),
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    height: 1,
                    letterSpacing: -0.5,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 18,
                  ),
                ),
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(left: 15, right: 15, top: 10),
              child: MaterialButton(
                height: 60,
                elevation: 0,
                color: Colors.black,
                disabledColor: const Color(0xffe8e8e8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    15,
                  ),
                ),
                onPressed: controller.isValid.isTrue
                    ? () async {
                        FocusScope.of(getContext()).requestFocus(FocusNode());
                        await Future.delayed(const Duration(milliseconds: 100));
                        controller.addToFavourite();
                      }
                    : null,
                child: Text(
                  Lang.current.confirm,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
