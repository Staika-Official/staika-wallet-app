/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/07
/// Time: 2:12 오후
class WalletEntity {
  final String name;
  final String price;
  final String unit;
  final String nameIcon;
  final String exchange;
  final bool isNew;
  final String stateRate;
  final bool isUp;
  final String currentExchange;

  WalletEntity(
      {required this.name,
      required this.price,
      required this.unit,
      required this.nameIcon,
      required this.exchange,
      required this.isNew,
      required this.currentExchange,
      required this.stateRate,
      required this.isUp});
}
