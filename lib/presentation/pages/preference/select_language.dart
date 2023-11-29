import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/preference/select_language_controller.dart';

class SelectLanguage extends BaseViewWidget<SelectLanguageController> {
  SelectLanguage({Key? key}) : super(key: key, controller: SelectLanguageController());

  List<Widget> _renderLanguagesList() {
    return [
      const Locale.fromSubtags(languageCode: 'ko', countryCode: 'KR'),
      const Locale.fromSubtags(languageCode: 'en', countryCode: 'US'),
    ]
        .map((language) => InkWell(
              onTap: () => controller!.selectLanguage(language),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      language.languageCode == 'ko' ? '한국어' : 'English',
                      style: const TextStyle(
                        fontSize: 16,
                        height: 14 / 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      controller!.selectedLanguage.value.languageCode == language.languageCode ? Lang.current.in_use : '',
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
  Widget setAppbarTitleChildWidget(SelectLanguageController? controller) {
    return Text(
      Lang.current.select_language,
      style: const TextStyle(
        color: Colors.black,
        height: 18 / 16,
        fontWeight: FontWeight.w500,
        fontSize: 16,
      ),
    );
  }

  @override
  Widget buildChildWidget(SelectLanguageController? controller) {
    return Obx(() {
      return Column(
        children: [
          ..._renderLanguagesList(),
        ],
      );
    });
  }
}
