// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:localizely_sdk/localizely_sdk.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class Lang {
  Lang();

  static Lang? _current;

  static Lang get current {
    assert(_current != null,
        'No instance of Lang was loaded. Try to initialize the Lang delegate before accessing Lang.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<Lang> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    if (!Localizely.hasMetadata()) {
      Localizely.setMetadata(_metadata);
    }
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = Lang();
      Lang._current = instance;

      return instance;
    });
  }

  static Lang of(BuildContext context) {
    final instance = Lang.maybeOf(context);
    assert(instance != null,
        'No instance of Lang present in the widget tree. Did you add Lang.delegate in localizationsDelegates?');
    return instance!;
  }

  static Lang? maybeOf(BuildContext context) {
    return Localizations.of<Lang>(context, Lang);
  }

  static final Map<String, List<String>> _metadata = {
    // skipped metadata for the 'intro.new-key' key,
    // skipped metadata for the 'intro.not-reviewed-text' key,
    // skipped metadata for the 'intro.too-long-text' key,
    // skipped metadata for the 'intro.welcome' key,
    // skipped metadata for the 'page.home.counter' key,
    // skipped metadata for the 'page.home.title' key,
    'testString': ['testVar'],
    'verification_cert_code_title': [],
    'verification_detail_title': [],
    'verification_terms_title': []
  };

  // skipped getter for the 'intro.new-key' key

  // skipped getter for the 'intro.not-reviewed-text' key

  // skipped getter for the 'intro.too-long-text' key

  // skipped getter for the 'intro.welcome' key

  // skipped getter for the 'page.home.counter' key

  // skipped getter for the 'page.home.title' key

  /// `테스트 문자 {testVar}`
  String testString(Object testVar) {
    return Intl.message(
      '테스트 문자 $testVar',
      name: 'testString',
      desc: '',
      args: [testVar],
    );
  }

  /// `문자로 전달된 \n인증번호 6자리를 입력해주세요.`
  String get verification_cert_code_title {
    return Intl.message(
      '문자로 전달된 \n인증번호 6자리를 입력해주세요.',
      name: 'verification_cert_code_title',
      desc: '인증번호 입력 화면',
      args: [],
    );
  }

  /// `본인인증에 필요한\n정보를 입력해주세요.`
  String get verification_detail_title {
    return Intl.message(
      '본인인증에 필요한\n정보를 입력해주세요.',
      name: 'verification_detail_title',
      desc: '본인인증 이름 입력 페이지 제목',
      args: [],
    );
  }

  /// `본인인증에 필요합니다.`
  String get verification_terms_title {
    return Intl.message(
      '본인인증에 필요합니다.',
      name: 'verification_terms_title',
      desc: '본인인증 약관창 제목',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<Lang> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'ko', countryCode: 'KR'),
      Locale.fromSubtags(languageCode: 'en', countryCode: 'US'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<Lang> load(Locale locale) => Lang.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
