import 'package:staika_app/data/models/wallet_qr_code_model.dart';
import 'package:staika_app/domain/repositories/get_qrcode_repo.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/08
/// Time: 6:35 오후
class GetQRCodeDataRepositoryImpl implements GetQRCodeDataRepository {

  @override
  WalletQRCodeModel getQRCodeData() {
    return WalletQRCodeModel(qrCodeData: '122211011021254105225252520');
  }

}