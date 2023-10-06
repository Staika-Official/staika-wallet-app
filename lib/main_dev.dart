import 'flavors.dart';
import 'main.dart' as main_;

void main({isTest = false}) {
  F.appFlavor = Flavor.dev;
  main_.main(isTest: isTest);
}
