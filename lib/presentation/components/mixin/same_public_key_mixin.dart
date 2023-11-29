import 'dart:async';

import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/08/17
/// Time: 3:39 오후
mixin SamePublicKeyMixin {
  Future isSamePublicKey(SendModel sendModel) async {
    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    final String? publicKey = await localSaveUseCase.loadPublicKey();
    if (publicKey != null && publicKey == sendModel.publicKey) {
      return Future.error(Lang.current.transaction_same_address_error);
    }
  }
}
