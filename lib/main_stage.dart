import 'package:staika_app/flavors.dart';

import 'main.dart' as main_;

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/08/08
/// Time: 2:06 오후
void main({isTest = false}) {
  F.appFlavor = Flavor.stage;
  main_.main(isTest: isTest);
}
