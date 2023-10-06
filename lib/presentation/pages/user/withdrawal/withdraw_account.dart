import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/withdraw_account_controller.dart';
import 'package:staika_app/presentation/pages/user/withdrawal/withdraw_confirm_component.dart';
import 'package:staika_app/presentation/pages/user/withdrawal/withdraw_info_component.dart';

class WithdrawAccount extends BaseViewWidget<WithdrawAccountController> {
  WithdrawAccount({Key? key}) : super(key: key, controller: WithdrawAccountController());

  @override
  Widget setAppbarTitleChildWidget(WithdrawAccountController? controller) {
    return Text(
      Lang.current.request_withdrawal,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 18 / 16,
      ),
    );
  }

  @override
  Widget buildChildWidget(WithdrawAccountController? controller) {
    return Obx(() {
      if (controller!.isLoading.value) {
        return Container();
      } else {
        return controller.isWithdrawable.value ? WithdrawConfirm(controller: controller) : WithdrawInfo(controller: controller);
      }
    });
  }
}
