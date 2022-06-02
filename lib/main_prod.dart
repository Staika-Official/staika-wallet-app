import 'flavors.dart';
import 'main.dart' as main_;

void main() {
  F.appFlavor = Flavor.PROD;
  main_.main();
}
