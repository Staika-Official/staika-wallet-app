import 'flavors.dart';
import 'main.dart' as main_;

void main({isTest = false}) {
  F.appFlavor = Flavor.DEV;
  main_.main(isTest: isTest);
}
