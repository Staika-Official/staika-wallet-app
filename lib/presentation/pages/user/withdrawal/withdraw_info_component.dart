import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/withdraw_account_controller.dart';

class WithdrawInfo extends StatelessWidget {
  final WithdrawAccountController controller;

  const WithdrawInfo({Key? key, required this.controller}) : super(key: key);

  List<Widget> renderAccountInfoList() {
    return controller.accounts.value
        .map((account) => AccountInfoComponent(
              coinImage: account.tokenInfo.logoUrl,
              coinName: account.tokenInfo.name,
              amount: account.balance.uiAmountString,
              symbol: account.tokenInfo.symbol,
            ))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeaderTitle(Lang.current.wallet_need_to_be_empty),
        Padding(
          padding: const EdgeInsets.only(
            top: 120,
            left: 20,
            right: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Lang.current.balance_by_coin,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              const Divider(
                color: Color(0xffe7e7e7),
                height: 40,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Obx(() {
                    return Column(
                      children: [
                        ...renderAccountInfoList(),
                      ],
                    );
                  }),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}

class AccountInfoComponent extends StatelessWidget {
  final String coinName;
  final String coinImage;
  final String amount;
  final String symbol;

  const AccountInfoComponent({Key? key, required this.coinName, required this.coinImage, required this.amount, required this.symbol}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 18,
                height: 18,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: CachedNetworkImage(
                    imageUrl: coinImage,
                    placeholder: (context, url) => const CircularProgressIndicator(),
                    errorWidget: (context, url, error) => const Icon(Icons.error),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  coinName,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    height: 1,
                  ),
                ),
              )
            ],
          ),
          Text(
            '$amount $symbol',
            style: const TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.w500,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }
}
