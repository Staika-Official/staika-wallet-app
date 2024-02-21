import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/join/finish_join_controller.dart';

class FinishJoin extends BaseViewWidget<FinishJoinController> {
  FinishJoin({Key? key}) : super(key: key, controller: FinishJoinController(), useDefaultContainer: false);

  @override
  bool setIsLeadingShow({bool isLeadingShow = true}) {
    return false;
  }

  @override
  Widget buildChildWidget(FinishJoinController? controller) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  SizedBox(
                    width: double.infinity,
                    child: Stack(
                      clipBehavior: Clip.none,
                      fit: StackFit.loose,
                      alignment: Alignment.center,
                      children: [
                        Positioned(
                          top: -120,
                          left: 20,
                          child: SizedBox(
                            width: getContext().width - 40,
                            child: Lottie.asset(
                              'assets/images/join_complete.json',
                              repeat: false,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 121,
                          height: 138,
                          child: Image(
                            image: AssetImage("assets/images/ic_staika.png"),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24.0),
                  Obx(() {
                    return Text(
                      controller!.isInVerificationStep.value ? Lang.current.wallet_created : Lang.current.sign_up_completed,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                    );
                  }),
                  const SizedBox(height: 24.0),
                  Text(
                    controller!.isInVerificationStep.value ? Lang.current.verification_completed_desc : Lang.current.asset_management_with_staika,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16, color: Color.fromARGB(255, 165, 165, 165), fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 24.0),
                  Obx(() {
                    return Visibility(
                      visible: controller.hasIntegration.value && !controller.isInVerificationStep.value,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 43),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(color: const Color.fromARGB(255, 251, 238, 218), borderRadius: BorderRadius.circular(15.0)),
                        child: Text(Lang.current.account_already_exist, textAlign: TextAlign.center),
                      ),
                    );
                  }),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Visibility(
                  visible: false,
                  child: InkWell(
                    child: Text(
                      Lang.current.enter_invitation_code,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color.fromARGB(255, 58, 58, 58)),
                    ),
                    onTap: () {
                      // tododo
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 16.0,
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              width: double.infinity,
              child: MaterialButton(
                key: const Key('next'),
                height: 60,
                elevation: 0,
                color: Colors.black,
                disabledColor: const Color(0xffe8e8e8),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(13),
                  ),
                ),
                onPressed: () {
                  controller!.next();
                },
                child: Text(
                  Lang.current.start,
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
      ),
    );
  }
}
