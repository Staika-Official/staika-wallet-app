import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/preference/select_currency_controller.dart';

class SelectCurrency extends BaseViewWidget<SelectCurrencyController> {
  SelectCurrency({Key? key}) : super(key: key, controller: SelectCurrencyController());

  List<Widget> _renderCurrenciesList() {
    return Currency.values
        .map((currency) => InkWell(
              onTap: () => controller!.selectCurrency(currency),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      currency.name.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 16,
                        height: 14 / 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      controller!.selectedCurrency.value.name == currency.name ? '사용중' : '',
                      style: const TextStyle(
                        color: Color(0xffa5a5a5),
                        fontSize: 16,
                        height: 14 / 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ))
        .toList();
  }

  @override
  Widget setAppbarTitleChildWidget(SelectCurrencyController? controller) {
    return const Text(
      '표시 통화 선택',
      style: TextStyle(
        color: Colors.black,
        height: 18 / 16,
        fontWeight: FontWeight.w500,
        fontSize: 16,
      ),
    );
  }

  @override
  Widget buildChildWidget(SelectCurrencyController? controller) {
    return Obx(() {
      return Column(
        children: [
          ..._renderCurrenciesList(),
        ],
      );
    });
  }
}
