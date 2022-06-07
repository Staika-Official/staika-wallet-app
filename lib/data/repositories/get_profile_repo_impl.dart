import 'package:staika_app/data/models/coin_main_profile_model.dart';
import 'package:staika_app/domain/repositories/get_profile_repo.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/07
/// Time: 4:14 오후
class GetProfileRepositoryImpl implements GetProfileRepository {

  @override
  CoinMainProfileModel getProfile() {
  return CoinMainProfileModel(currentPrice: '123,456,489 원',profileImage: 'assets/images/coin_main_profile.png',profileName: '나는야 박춘복');
  }

}