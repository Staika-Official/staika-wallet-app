import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/withdraw_account_controller.dart';

class WithdrawComplete extends StatelessWidget {
  const WithdrawComplete({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    WithdrawAccountController controller = Get.put(WithdrawAccountController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SizedBox(
          height: double.infinity,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        Lang.current.withdrawal_completed,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          height: 1,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: Text(
                          Lang.current.thank_you_for_using,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xff565656),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            height: 20 / 16,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 15,
                ),
                width: double.infinity,
                child: MaterialButton(
                  height: 60,
                  elevation: 0,
                  color: Colors.black,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(13),
                    ),
                  ),
                  onPressed: () => controller.logout(),
                  child: Text(
                    Lang.current.confirm,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
