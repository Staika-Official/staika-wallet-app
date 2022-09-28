import 'package:staika_app/data/models/send_model.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/20
/// Time: 6:32 오후
abstract class SelectFavoriteImp<T extends SendModel>{
  selectFavorite(T item, {Function({required String msg})? toast});
  selectMember(T member);
}