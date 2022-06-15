import 'package:staika_app/core/network/verification_apis.dart';
import 'package:staika_app/data/models/term_list_item_model.dart';
import 'package:staika_app/domain/repositories/terms_list_repo.dart';
import 'package:dio/dio.dart';

class VerificationTermsListImpl implements VerificationTermsListRepository {
  @override
  Future<List<TermListItem>> getTermsList() async {
    final Dio dio = Dio();
    final VerificationApis client = VerificationApis(dio);
    // return client.getTermsList();
    return [
      const TermListItem(title: "개인정보 이용동의", termCode: "01", isRequired: true),
      const TermListItem(title: "고유식별보호 처리 동의", termCode: "02", isRequired: true),
      const TermListItem(title: "통신사 이용약관 동의", termCode: "03", isRequired: true),
      const TermListItem(title: "서비스 이용약관", termCode: "04", isRequired: true),
    ].toList();
  }
}
