import 'package:get/get.dart';
import 'package:staika_app/data/models/board_list_item_model.dart';

class BoardController extends GetxController {
  final RxString boardType = ''.obs;
  final RxInt selectedItem = 0.obs;
  RxString get boardName {
    if (boardType.value == 'NOTICE') {
      return '공지사항'.obs;
    } else {
      return 'FAQ'.obs;
    }
  }

  RxList<BoardListItem> get boardList {
    if (boardType.value == 'NOTICE') {
      return [
        BoardListItem(title: '[공지] 신규 서비스 출시', date: '2000-01-02T13:14:15.678', content: '애플 운영업체에서 자사 앱 마켓 자사 결제 시스템을 개발하여 이용하는 결제 방식입니다.'),
        BoardListItem(title: '[공지]신규 게임 앱 ‘투투투’ 출시', date: '2000-01-02T13:14:15.678', content: '애플 운영업체에서 자사 앱 마켓 자사 결제 시스템을 개발하여 이용하는 결제 방식입니다.'),
        BoardListItem(title: '[공지] 정기점검 안내', date: '2000-01-02T13:14:15.678', content: '애플 운영업체에서 자사 앱 마켓 자사 결제 시스템을 개발하여 이용하는 결제 방식입니다.'),
      ].obs;
    } else {
      return [
        BoardListItem(title: 'Q. 인앱 결제가 무엇인가요?', date: '2000-01-02T13:14:15.678', content: '애플 운영업체에서 자사 앱 마켓 자사 결제 시스템을 개발하여 이용하는 결제 방식입니다.'),
        BoardListItem(title: 'Q. 인앱 결제 외에 결제 방법은 없나요?', date: '2000-01-02T13:14:15.678', content: '애플 운영업체에서 자사 앱 마켓 자사 결제 시스템을 개발하여 이용하는 결제 방식입니다.'),
        BoardListItem(title: 'Q. 바탕화면을 바꿀수 없나요?', date: '2000-01-02T13:14:15.678', content: '애플 운영업체에서 자사 앱 마켓 자사 결제 시스템을 개발하여 이용하는 결제 방식입니다.'),
      ].obs;
    }
  }

  @override
  void onInit() {
    boardType.value = Get.arguments['boardType'];
    super.onInit();
  }

  void toggleItems(newState, index) {
    if (newState) {
      selectedItem.value = index;
    } else {
      selectedItem.value = -1;
    }
  }
}
