import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/common/number_format.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/text_with_midellipsis.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/nft/nft_transaction_list_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/02
/// Time: 6:41 오후
class NftTransactionListView extends BaseViewWidget<NftTransactionListController> {
  NftTransactionListView({Key? key}) : super(key: key, controller: NftTransactionListController());

  @override
  Widget setAppbarTitleChildWidget(NftTransactionListController? controller) {
    return Text(
      Lang.current.nft_transactions,
      textAlign: TextAlign.center,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 16,
        height: 18 / 16,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  @override
  Widget buildChildWidget(NftTransactionListController? controller) {
    controller!;
    return LayoutBuilder(builder: (context, contstraints) {
      return RefreshIndicator(
        onRefresh: () async => controller.getNftTransactionsList(),
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          controller: controller.getScrollController(),
          child: Obx(() {
            return Padding(
              padding: const EdgeInsets.only(top: 16),
              child: controller.nftTransactions.isNotEmpty
                  ? Column(
                      children: [
                        ...controller.nftTransactions.map(
                          (transaction) => InkWell(
                            onTap: () {
                              Get.toNamed(Routes.webView, arguments: {'url': transaction.explorerUrl});
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 20,
                                ),
                                Row(
                                  children: [
                                    const SizedBox(
                                      width: 20,
                                    ),
                                    SvgPicture.asset(
                                      controller.getTransactionImagePath(transaction.type!),
                                      width: 18,
                                      height: 18,
                                    ),
                                    const SizedBox(
                                      width: 6,
                                    ),
                                    Text(controller.getTransactionTypeText(transaction.type!)),
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5, right: 20),
                                  child: Row(
                                    children: [
                                      const SizedBox(
                                        width: 46,
                                      ),
                                      Expanded(
                                        child: Text(
                                          NumberFormatUtil.formatDate(transaction.createdDate!),
                                          style: const TextStyle(color: Color.fromARGB(255, 165, 165, 165), fontSize: 12),
                                        ),
                                      ),
                                      transaction.error != null
                                          ? Text(
                                              Lang.current.transaction_type_failure,
                                              style: const TextStyle(color: Color(0xFFF10000), fontSize: 12),
                                            )
                                          : Text(
                                              Lang.current.complete,
                                              style: const TextStyle(color: Color.fromARGB(255, 165, 165, 165), fontSize: 12),
                                            )
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    const SizedBox(
                                      width: 46,
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(right: 20),
                                        child: TextWithMidEllipsis(
                                          transaction.signature ?? "",
                                          textAlign: TextAlign.start,
                                          style: const TextStyle(color: Color.fromARGB(255, 165, 165, 165), fontSize: 12),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        alignment: Alignment.centerRight,
                                        margin: const EdgeInsets.symmetric(horizontal: 20),
                                        child: Image.asset(
                                          'assets/images/ic_arrow_more.png',
                                          width: 18,
                                          height: 18,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const Divider(
                                  indent: 15,
                                  endIndent: 15,
                                  color: Color(0xffeeeeee),
                                  height: 20,
                                  thickness: 1,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  : ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: contstraints.maxHeight,
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 200),
                              child: Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 91,
                                      height: 91,
                                      decoration: BoxDecoration(
                                        color: const Color(0xfff5f5f5),
                                        borderRadius: BorderRadius.circular(46),
                                      ),
                                      child: Center(
                                        child: SvgPicture.asset('assets/images/ic_no_history.svg'),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 16),
                                      child: Text(
                                        Lang.current.no_nft_transaction,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Color(0xFF7B7B7B),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            );
          }),
        ),
      );
    });
  }
}
