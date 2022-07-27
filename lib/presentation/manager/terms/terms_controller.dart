import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/data/models/terms_history_model.dart';
import 'package:staika_app/data/repositories/board_post_impl.dart';
import 'package:staika_app/data/repositories/term_repo_impl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/domain/use_cases/terms_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class TermsController extends BaseGetXController {
  final BoardPostRepositoryImpl _boardPostRepositoryImpl = BoardPostRepositoryImpl();
  final TermsUseCase _termsUseCase = TermsUseCase();
  final MemberUseCase _memberUseCase = MemberUseCase();
  final RxString termType = ''.obs;
  final Rx<BoardPostsEntity> term = Rx(BoardPostsEntity(id: -1, title: '', content: ''));
  final RxBool agreeMarketing = false.obs;

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list
      ..add(_termsUseCase)
      ..add(_memberUseCase);
  }

  @override
  void onInit() {
    super.onInit();
    termType.value = Get.arguments['termType'] ?? '';
    getTerm();
    initMarketingAgreeStatus();
  }

  void getTerm() {
    if (termType.value.isEmpty) {
      BoardPostsEntity term = BoardPostsEntity.fromJson(Get.arguments['term'].toJson());
      this.term.value = term;
    } else {
      CancelToken cancelToken = CancelToken();
      _boardPostRepositoryImpl.getPosts(token: cancelToken, boardTypes: termType.value).then((term) => this.term.update((termContents) {
            this.term.value = term.first;
          }));
    }
  }

  void initMarketingAgreeStatus() async {
    MemberUserModel userModel = await _memberUseCase.getMemberUserInfo();
    agreeMarketing.value = userModel.marketingChecked;
  }

  void toggleSwitch(val, {Function(String)? error}) async {
    agreeMarketing.value = val;
    await _termsUseCase.agreeJoinTerms([TermsHistoryModel(terms: term.value.title, postId: term.value.id, activated: val, boardType: term.value.boardType)], error: error);
  }
}
