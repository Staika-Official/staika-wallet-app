// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ko_KR locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ko_KR';

  static String m0(testVar) => "테스트 문자 ${testVar}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "testString": m0,
        "verification_cert_code_title":
            MessageLookupByLibrary.simpleMessage("문자로 전달된 \n인증번호 6자리를 입력해주세요."),
        "verification_detail_title":
            MessageLookupByLibrary.simpleMessage("본인인증에 필요한\n정보를 입력해주세요."),
        "verification_terms_title":
            MessageLookupByLibrary.simpleMessage("본인인증에 필요합니다.")
      };
}
