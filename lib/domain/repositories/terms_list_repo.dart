import 'package:staika_app/data/models/term_list_item_model.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 11:24 오전
abstract class VerificationTermsListRepository {
  Future<List<TermListItem>> getTermsList();
}
