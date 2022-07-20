import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_coin_completion_controller.dart';
import 'package:staika_app/presentation/pages/coin/wallet/detail/wallet_detail_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/21
/// Time: 6:28 오후
class SendCoinCompletionView extends BaseViewWidget<SendCoinCompletionController> {
  SendCoinCompletionView({Key? key}) : super(key: key, controller: SendCoinCompletionController());

  @override
  bool setIsLeadingShow({bool isLeadingShow = true}) {
    return false;
  }

  @override
  Widget buildChildWidget(SendCoinCompletionController? controller) {
    controller!;
    // EventService coinController = Get.find<EventService>();
    final WalletItemModel walletModel = WalletItemModel(priceInfo: PriceInfoModel());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  Container(
                    margin: const EdgeInsets.only(top: 20),
                    width: 90,
                    height: 90,
                    child: Lottie.asset('assets/images/coin_success.json', repeat: false),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 20),
                    child: const Text(
                      '코인 보내기 완료 ',
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        margin: const EdgeInsets.only(left: 12),
                        width: 36,
                        height: 36,
                        child: Image.network(walletModel.tokenInfo.logoUrl),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '230 ${walletModel.tokenInfo.symbol}',
                        style: const TextStyle(fontSize: 26),
                      ),
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 20),
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 239, 239, 239),
                        borderRadius: BorderRadius.circular(15.0)),
                    child: const Text(
                      '받는 사람 : 당근이 아빠',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        const Text(
                          '수량',
                          style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                        ),
                        Text(
                          '23.1 ${walletModel.tokenInfo.symbol}',
                          style: const TextStyle(
                              fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        const Text(
                          '수수료',
                          style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                        ),
                        Text(
                          '${walletModel.priceInfo.price} ${walletModel.tokenInfo.symbol}',
                          style: const TextStyle(
                              fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        const Text(
                          '총 출금액',
                          style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                        ),
                        Text(
                          '${walletModel.priceInfo.price} ${walletModel.tokenInfo.symbol}',
                          style: const TextStyle(
                              fontSize: 16, color: Color.fromARGB(255, 123, 123, 123)),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        const SizedBox(),
                        Text(
                          '≈ ₩ ${walletModel.priceInfo.price}',
                          style: const TextStyle(
                              fontSize: 14, color: Color.fromARGB(255, 123, 123, 123)),
                        ),
                      ],
                    ),
                  ),
                  Container(margin: const EdgeInsets.only(top: 20), child: const Divider()),
                  Container(
                    margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        const Text(
                          '거래후 잔고',
                          style: TextStyle(fontSize: 16),
                        ),
                        Text(
                          '23.1 ${walletModel.tokenInfo.symbol}',
                          style: const TextStyle(
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        const SizedBox(),
                        Text(
                          '≈ ₩ ${walletModel.priceInfo.price}',
                          style: const TextStyle(
                              fontSize: 14, color: Color.fromARGB(255, 123, 123, 123)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          width: double.infinity,
          margin: EdgeInsets.only(bottom: 20),
          height: 60,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              onPrimary: Colors.white,
              primary: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {
              Get.offUntil(GetPageRoute(page: () => WalletDetailView()),
                  ModalRoute.withName(Routes.coinList));
            },
            child: const Text('확인'),
          ),
        )
      ],
    );
  }
}
