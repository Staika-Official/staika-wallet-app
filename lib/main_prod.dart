import 'flavors.dart';
import 'main.dart' as main_;

void main() {
  F.appFlavor = Flavor.prod;
  main_.main();
}
