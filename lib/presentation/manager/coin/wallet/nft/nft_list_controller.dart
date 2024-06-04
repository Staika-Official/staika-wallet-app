import 'package:get/get.dart';
import 'package:staika_app/data/models/nft_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/components/mixin/scroll_controller_mixin.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class NftListController extends BaseGetXController with ScrollControllerMixin {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final RxList<NftModel> nftList = RxList<NftModel>.empty();
  final RxBool showTopButton = RxBool(false);

  final RxBool isNextSearch = RxBool(true);

  @override
  List<BaseUseCase> creationUseCase() {
    return [_walletsUseCase];
  }

  @override
  void onInit() {
    super.onInit();

    getNftList();
  }

  Future<void> getNftList() async {
    if (nftList.isNotEmpty) nftList.clear();
    List<NftModel> list = await _walletsUseCase.getNftList();
    nftList.addAll(list);
  }
}
