import 'package:staika_app/data/models/term_list_item_model.dart';

abstract class TermsListRepository {
  Future<List<TermListItem>> getTermsList();
}
