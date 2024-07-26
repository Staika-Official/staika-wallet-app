import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';

void showBottomSheet({
  required Widget contentWidget,
  bool isDismissible = true,
  bool isScrollControlled = false,
}) {
  Get.bottomSheet(
    Wrap(
      children: [
        SafeArea(
          child: contentWidget,
        ),
      ],
    ),
    isDismissible: isDismissible,
    isScrollControlled: isScrollControlled,
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),
  );
}

void showCannotFindEmailAlert() {
  showBottomSheet(
    isDismissible: false,
    contentWidget: Container(
      width: double.infinity,
      padding: const EdgeInsets.only(
        top: 48,
        left: 20,
        right: 20,
      ),
      child: Column(
        children: [
          const SizedBox(
            width: 60,
            height: 60,
            child: Image(
              image: AssetImage("assets/images/ic_alert.png"),
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Text(
              Lang.current.cannot_find_email,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.3,
              ),
            ),
          ),
          Text(
            Lang.current.cannot_find_email_desc,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.3,
              color: Color(0xff7b7b7b),
            ),
            textAlign: TextAlign.center,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 41),
            child: SizedBox(
              width: double.infinity,
              child: MaterialButton(
                onPressed: () => Get.back(),
                height: 55,
                elevation: 0,
                color: Colors.black,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(15),
                  ),
                ),
                child: Text(
                  Lang.current.confirm,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    ),
  );
}
