// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ko_KR locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ko_KR';

  static String m0(count) => "${Intl.plural(count, zero: '달러', other: '달러')}";

  static String m1(testVar) => "테스트 문자 ${testVar}";

  static String m2(count) =>
      "${Intl.plural(count, zero: '총 ${count}개', other: '총 ${count}개')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "accept_marketing_info":
            MessageLookupByLibrary.simpleMessage("마케팅 정보 수신 동의"),
        "account_already_exist": MessageLookupByLibrary.simpleMessage(
            "기존에 가입된 회원정보가 있어 계정 연동이 완료 되었습니다. 연결된 계정은 \'계정 정보\'에서 확인 가능합니다."),
        "account_creation_fee":
            MessageLookupByLibrary.simpleMessage("계정 생성 수수료"),
        "account_info": MessageLookupByLibrary.simpleMessage("계정 정보"),
        "add": MessageLookupByLibrary.simpleMessage("추가"),
        "add_address_to_favourite":
            MessageLookupByLibrary.simpleMessage("자주쓰는 주소를 즐겨찾기에 등록해보세요"),
        "address": MessageLookupByLibrary.simpleMessage("주소"),
        "address_copied": MessageLookupByLibrary.simpleMessage("주소가 복사 되었습니다."),
        "agree_to_all": MessageLookupByLibrary.simpleMessage("모든 항목 동의하기"),
        "agree_to_required_items":
            MessageLookupByLibrary.simpleMessage("필수항목 모두 동의하기"),
        "agree_to_required_terms":
            MessageLookupByLibrary.simpleMessage("서비스 이용을 위해\n필수 약관에 동의해주세요."),
        "agree_to_withdraw":
            MessageLookupByLibrary.simpleMessage("탈퇴에 최종 동의하십니까?"),
        "alert": MessageLookupByLibrary.simpleMessage("알림"),
        "all_benefits_disappear": MessageLookupByLibrary.simpleMessage(
            "스타이카에서 제공하는\n모든 혜택이 사라지게됩니다.\n\n정말 탈퇴 하시겠어요?"),
        "allow_photo_access": MessageLookupByLibrary.simpleMessage(
            "사진을 변경하시려면 사진 접근을 허용해주세요.\n지금 설정 하시겠습니까?"),
        "asset_management_with_staika": MessageLookupByLibrary.simpleMessage(
            "회원가입이 완료 되었습니다. 이제 스타이카와 함께 편안한\n디지털 자산관리를 시작해보세요."),
        "backup_key": MessageLookupByLibrary.simpleMessage("비공개키 백업하기"),
        "balance": MessageLookupByLibrary.simpleMessage("잔액"),
        "balance_after_transaction":
            MessageLookupByLibrary.simpleMessage("거래 후 잔고"),
        "balance_by_coin":
            MessageLookupByLibrary.simpleMessage("코인 별 잔여 잔고는 아래와 같습니다."),
        "blockchain_network_error": MessageLookupByLibrary.simpleMessage(
            "블록체인 네트워크의 불안정 혹은 일시적인\n오류로 지갑 생성을 완료할 수 없었습니다. \n죄송하지만 잠시 후 다시 시도해 주세요."),
        "burn": MessageLookupByLibrary.simpleMessage("소각"),
        "camera_access": MessageLookupByLibrary.simpleMessage("카메라 액세스"),
        "cancel": MessageLookupByLibrary.simpleMessage("취소"),
        "cannot_find_email":
            MessageLookupByLibrary.simpleMessage("이메일을 확인할 수 없습니다"),
        "cannot_find_email_desc": MessageLookupByLibrary.simpleMessage(
            "설정 > [사용자 이름] > iCloud > 나의 이메일 가리기에서 스타이카 앱을 검색하여 전달 받을 이메일 주소를 활성화한 후 다시 시도해 주세요."),
        "cannot_send": MessageLookupByLibrary.simpleMessage("송금할수 없습니다"),
        "carrier": MessageLookupByLibrary.simpleMessage("통신사"),
        "check_before_withdraw":
            MessageLookupByLibrary.simpleMessage("탈퇴 전 꼭 확인해주세요."),
        "check_internet":
            MessageLookupByLibrary.simpleMessage("인터넷 연결을 확인해주세요"),
        "collection": MessageLookupByLibrary.simpleMessage("컬렉션"),
        "commission": MessageLookupByLibrary.simpleMessage("수수료"),
        "complete": MessageLookupByLibrary.simpleMessage("완료"),
        "confirm": MessageLookupByLibrary.simpleMessage("확인"),
        "confirm_password_before_create":
            MessageLookupByLibrary.simpleMessage("비밀번호 등록 전에 꼭 확인하세요!"),
        "confirm_password_for_safety": MessageLookupByLibrary.simpleMessage(
            "안전한 지갑 사용을 위해\n이체 비밀번호\n를 확인합니다."),
        "confirm_recipient":
            MessageLookupByLibrary.simpleMessage("받는 사람을 확인해주세요"),
        "confirm_transfer_password":
            MessageLookupByLibrary.simpleMessage("이체 비밀번호 확인"),
        "confirmed": MessageLookupByLibrary.simpleMessage("확인했습니다"),
        "confirmed_content":
            MessageLookupByLibrary.simpleMessage("아래의 내용을 모두 확인했습니다."),
        "contactable_email": MessageLookupByLibrary.simpleMessage(
            "그렇다면 저희가 연락 가능한\n이메일 주소를 입력해주세요."),
        "copy_address": MessageLookupByLibrary.simpleMessage("주소 복사"),
        "copy_clipboard": MessageLookupByLibrary.simpleMessage("클립보드 복사"),
        "creating_wallet":
            MessageLookupByLibrary.simpleMessage("지갑을 만들고 있습니다."),
        "currency_dollar": m0,
        "currency_won": MessageLookupByLibrary.simpleMessage("원"),
        "date_of_birth": MessageLookupByLibrary.simpleMessage("생년월일"),
        "domestic": MessageLookupByLibrary.simpleMessage("내국인"),
        "easy_sign_up": MessageLookupByLibrary.simpleMessage("쉽고 간편한 회원가입"),
        "edit": MessageLookupByLibrary.simpleMessage("수정 하기"),
        "email_address": MessageLookupByLibrary.simpleMessage("이메일 주소"),
        "enable_camera_for_qr": MessageLookupByLibrary.simpleMessage(
            "QR코드를 스캔하려면 카메라 액세스를 활성화해야 합니다.\n지금 설정 하시겠습니까?"),
        "enter_address": MessageLookupByLibrary.simpleMessage("주소 입력"),
        "enter_address_and_favourite_name":
            MessageLookupByLibrary.simpleMessage("주소와 즐겨찾기명을 입력해 주세요"),
        "enter_email_again":
            MessageLookupByLibrary.simpleMessage("이메일 다시 입력하기"),
        "enter_invitation_code":
            MessageLookupByLibrary.simpleMessage("친구 초대코드 입력하러가기 >>"),
        "enter_name": MessageLookupByLibrary.simpleMessage("이름을 입력해주세요"),
        "enter_receiving_address":
            MessageLookupByLibrary.simpleMessage("받는 주소를 입력해주세요"),
        "enter_transfer_password":
            MessageLookupByLibrary.simpleMessage("이체 비밀번호를 입력해주세요"),
        "enter_user": MessageLookupByLibrary.simpleMessage("사용자를 입력해주세요"),
        "enter_verification_code":
            MessageLookupByLibrary.simpleMessage("인증코드 입력"),
        "enter_without_hyphenes":
            MessageLookupByLibrary.simpleMessage("-없이 입력"),
        "estimated_transaction_fee":
            MessageLookupByLibrary.simpleMessage("예상 전송 수수료"),
        "event_in_preparation":
            MessageLookupByLibrary.simpleMessage("이벤트를 준비중입니다. \n조금만 기다려주세요!"),
        "exceeded_file_size":
            MessageLookupByLibrary.simpleMessage("해당 파일은 업로드 제한 용량을 초과하였습니다."),
        "exit": MessageLookupByLibrary.simpleMessage("종료"),
        "favourite": MessageLookupByLibrary.simpleMessage("즐겨찾기"),
        "favourite_added":
            MessageLookupByLibrary.simpleMessage("즐겨찾기가 추가 되었습니다."),
        "favourite_name": MessageLookupByLibrary.simpleMessage("즐겨찾기명"),
        "favourite_removed":
            MessageLookupByLibrary.simpleMessage("즐겨찾기가 해제 되었습니다."),
        "fee": MessageLookupByLibrary.simpleMessage("수수료"),
        "female": MessageLookupByLibrary.simpleMessage("여성"),
        "foreign": MessageLookupByLibrary.simpleMessage("외국인"),
        "fortnight_login_recover_account": MessageLookupByLibrary.simpleMessage(
            "탈퇴 후 14일 이내 로그인 시\n기존 회원정보 계정으로 복구됩니다.\n복구를 하시겠습니까? "),
        "gender": MessageLookupByLibrary.simpleMessage("성별"),
        "identity_verification": MessageLookupByLibrary.simpleMessage("본인인증"),
        "identity_verification_completed":
            MessageLookupByLibrary.simpleMessage("본인인증이 완료되었습니다."),
        "in_use": MessageLookupByLibrary.simpleMessage("사용중"),
        "incorrect_password":
            MessageLookupByLibrary.simpleMessage("비밀번호가 틀렸습니다."),
        "incorrect_password_reenter":
            MessageLookupByLibrary.simpleMessage("이체 비밀번호가 틀렸습니다. \n재입력해주세요."),
        "insufficient_char":
            MessageLookupByLibrary.simpleMessage("3자 이상 입력해주세요."),
        "insufficient_fee":
            MessageLookupByLibrary.simpleMessage("수수료 부족으로 진행할 수 없습니다. "),
        "insufficient_sol_balance":
            MessageLookupByLibrary.simpleMessage("수수료로 지급할 SOL 잔액이 부족합니다."),
        "key_copied": MessageLookupByLibrary.simpleMessage("복사했습니다."),
        "key_malformed": MessageLookupByLibrary.simpleMessage(
            "지갑 비공개키가 손상되어 계좌 지갑을  재발행해야 합니다. "),
        "key_verified": MessageLookupByLibrary.simpleMessage(
            "이체 비밀번호가 정상 인증되었습니다.\n안전하게 지갑을 이용하실 수 있습니다."),
        "later": MessageLookupByLibrary.simpleMessage("나중에"),
        "locked_up_token_no_detail":
            MessageLookupByLibrary.simpleMessage("토큰 락업은 상세 정보를 제공하지 않습니다."),
        "logged_in_another_device": MessageLookupByLibrary.simpleMessage(
            "동일한 아이디로 중복 로그인하여 사용 중인 다른 기기는 자동 로그아웃 처리 되었습니다."),
        "login_failed": MessageLookupByLibrary.simpleMessage("로그인에 실패하였습니다."),
        "login_with_apple": MessageLookupByLibrary.simpleMessage("Apple로 로그인"),
        "login_with_google":
            MessageLookupByLibrary.simpleMessage("Google로 로그인"),
        "logout": MessageLookupByLibrary.simpleMessage("로그아웃"),
        "main_tab_menu_coin": MessageLookupByLibrary.simpleMessage("코인"),
        "main_tab_menu_event": MessageLookupByLibrary.simpleMessage("이벤트"),
        "maintenance_desc":
            MessageLookupByLibrary.simpleMessage("이용에 불편을 드려 죄송합니다."),
        "maintenance_title":
            MessageLookupByLibrary.simpleMessage("서비스 점검중 입니다."),
        "male": MessageLookupByLibrary.simpleMessage("남성"),
        "marketing_consent": MessageLookupByLibrary.simpleMessage("마케팅 동의"),
        "member": MessageLookupByLibrary.simpleMessage("회원"),
        "minimum_update": MessageLookupByLibrary.simpleMessage(
            "최신 버전이 출시되었습니다.\n업데이트 후 이용해 주시기 바랍니다."),
        "mint": MessageLookupByLibrary.simpleMessage("발행"),
        "more_char": MessageLookupByLibrary.simpleMessage("3자 이상 입력해주세요."),
        "move_to_verification_desc": MessageLookupByLibrary.simpleMessage(
            "코인을 보내기 위해서는\n본인인증이 필요하여\n인증페이지로 이동합니다."),
        "name": MessageLookupByLibrary.simpleMessage("이름"),
        "nationality": MessageLookupByLibrary.simpleMessage("국적"),
        "need_to_recreate_wallet": MessageLookupByLibrary.simpleMessage(
            "기존 지갑의 잔액은 안전하게 보관 후\n새 지갑으로 이체될 예정입니다. \n확인을 누르시면 새 지갑 발행을 하실 수 있습니다."),
        "need_update": MessageLookupByLibrary.simpleMessage("업데이트가 필요합니다."),
        "need_update_desc": MessageLookupByLibrary.simpleMessage(
            "앱을 원활하게 사용하기 위해서\n업데이트가 필요합니다."),
        "need_verification":
            MessageLookupByLibrary.simpleMessage("본인인증이 필요합니다"),
        "never_share_key":
            MessageLookupByLibrary.simpleMessage("비공개키를 절대 공유하지 마세요!"),
        "never_share_key_desc": MessageLookupByLibrary.simpleMessage(
            "누군가 귀하의 비공개키를 알면 귀하의 계정을\n완벽하게 제어할 수 있습니다."),
        "news_event_notification":
            MessageLookupByLibrary.simpleMessage("신규 앱 & 이벤트 알림"),
        "next": MessageLookupByLibrary.simpleMessage("다음"),
        "nft_collectable": MessageLookupByLibrary.simpleMessage("NFT 콜랙터블"),
        "nft_description": MessageLookupByLibrary.simpleMessage("NFT 설명"),
        "nft_transactions": MessageLookupByLibrary.simpleMessage("NFT 거래내역"),
        "nft_transfer_confirm_title":
            MessageLookupByLibrary.simpleMessage("NFT를 전송하시겠습니까?"),
        "nickname_more_char":
            MessageLookupByLibrary.simpleMessage("회원명은 최소 2자 이상 입력해주세요."),
        "no": MessageLookupByLibrary.simpleMessage("아니요"),
        "no_account_fee_desc": MessageLookupByLibrary.simpleMessage(
            "받는 분께서 토큰 계정을 가지고 있지 않아 계정 생성 비용이 발생하며, 이를 이해하고 진행을 원합니다."),
        "no_change": MessageLookupByLibrary.simpleMessage("변경점 없음"),
        "no_device_id": MessageLookupByLibrary.simpleMessage("DeviceId가 없습니다"),
        "no_nft_transaction":
            MessageLookupByLibrary.simpleMessage("NFT 거래내역이 없습니다."),
        "no_nfts": MessageLookupByLibrary.simpleMessage("NFT가 없습니다."),
        "no_photo_picked":
            MessageLookupByLibrary.simpleMessage("선택 된 사진이 없습니다."),
        "no_recent_list": MessageLookupByLibrary.simpleMessage("최근목록이 없습니다."),
        "no_search_result": MessageLookupByLibrary.simpleMessage("검색결과가 없습니다."),
        "no_transaction": MessageLookupByLibrary.simpleMessage("거래내역이 없습니다."),
        "no_user_information":
            MessageLookupByLibrary.simpleMessage("유저 정보가 없습니다."),
        "no_wallet": MessageLookupByLibrary.simpleMessage("wallet 존재안함"),
        "no_wallet_error": MessageLookupByLibrary.simpleMessage("지갑 없음 에러 "),
        "not_want_to_share_email": MessageLookupByLibrary.simpleMessage(
            "앗! 소셜 로그인 이메일 공유를\n원치 않으셨군요. "),
        "notice": MessageLookupByLibrary.simpleMessage("공지사항"),
        "notifications": MessageLookupByLibrary.simpleMessage("알림"),
        "optional": MessageLookupByLibrary.simpleMessage("선택"),
        "password_not_matched":
            MessageLookupByLibrary.simpleMessage("비밀번호가 일치하지 않습니다."),
        "password_not_stored": MessageLookupByLibrary.simpleMessage(
            "스타이카 월렛은 회원님의 비밀번호를\n저장하지 않기 때문에 비밀번호 찾기 또한\n불가능 합니다. 설정하신 비밀번호는\n반드시 안전하게 보관해 주시길 바랍니다."),
        "password_validation_info": MessageLookupByLibrary.simpleMessage(
            "8~16자로 영문, 숫자, 특수문자를 조합해주세요."),
        "paste_address": MessageLookupByLibrary.simpleMessage("주소 붙여넣기"),
        "phone_number": MessageLookupByLibrary.simpleMessage("전화번호"),
        "photo_access": MessageLookupByLibrary.simpleMessage("사진 엑세스"),
        "platform": MessageLookupByLibrary.simpleMessage("서비스"),
        "please_check": MessageLookupByLibrary.simpleMessage("꼭, 확인해주세요!"),
        "please_confirm": MessageLookupByLibrary.simpleMessage("확인해주세요"),
        "please_enter_confirmed": MessageLookupByLibrary.simpleMessage(
            "위 내용을 인지했다면 ‘확인했습니다’를 입력해주세요"),
        "privacy_policy": MessageLookupByLibrary.simpleMessage("개인정보 처리방침"),
        "proceed_account_restoration":
            MessageLookupByLibrary.simpleMessage("계정 복구 진행"),
        "quick_transaction":
            MessageLookupByLibrary.simpleMessage("빠르고 안전한 디지털 자산 송금"),
        "receive": MessageLookupByLibrary.simpleMessage("받기"),
        "recent": MessageLookupByLibrary.simpleMessage("최근"),
        "recipient": MessageLookupByLibrary.simpleMessage("받는 사람"),
        "recommend_update": MessageLookupByLibrary.simpleMessage(
            "최신 버전이 출시되었습니다.\n지금 업데이트 하시겠습니까?"),
        "recover_account":
            MessageLookupByLibrary.simpleMessage("기존 회원정보로 계정이 복구됩니다."),
        "register_password_for_safety": MessageLookupByLibrary.simpleMessage(
            "안전한 지갑 사용을 위해\n이체 비밀번호를\n등록해주세요. "),
        "request_withdrawal": MessageLookupByLibrary.simpleMessage("회원 탈퇴 신청"),
        "required": MessageLookupByLibrary.simpleMessage("필수"),
        "resend": MessageLookupByLibrary.simpleMessage("재전송"),
        "reset": MessageLookupByLibrary.simpleMessage("초기화"),
        "retry": MessageLookupByLibrary.simpleMessage("재시도"),
        "scan_qr": MessageLookupByLibrary.simpleMessage("QR코드를 스캔하세요"),
        "search_member": MessageLookupByLibrary.simpleMessage("회원 검색"),
        "secure_asset_management":
            MessageLookupByLibrary.simpleMessage("편안한 마음 편안한 디지털 자산 관리"),
        "select_carrier": MessageLookupByLibrary.simpleMessage("통신사 선택"),
        "select_display_currency":
            MessageLookupByLibrary.simpleMessage("표시 통화 선택"),
        "select_language": MessageLookupByLibrary.simpleMessage("언어 선택"),
        "send": MessageLookupByLibrary.simpleMessage("보내기"),
        "send_request_fail": MessageLookupByLibrary.simpleMessage("보내기 신청 실패"),
        "send_request_success":
            MessageLookupByLibrary.simpleMessage("보내기 신청 완료"),
        "send_token_confirmation":
            MessageLookupByLibrary.simpleMessage("코인을 송금하시겠습니까?"),
        "send_verification_code":
            MessageLookupByLibrary.simpleMessage("인증 코드 발송"),
        "settings": MessageLookupByLibrary.simpleMessage("설정"),
        "share_address": MessageLookupByLibrary.simpleMessage("주소 공유"),
        "sign_up_completed":
            MessageLookupByLibrary.simpleMessage("회원가입이 완료 되었습니다."),
        "skip": MessageLookupByLibrary.simpleMessage("건너뛰기"),
        "sns_login": MessageLookupByLibrary.simpleMessage("SNS로그인"),
        "staika_wallet_decentralised_password_not_saved":
            MessageLookupByLibrary.simpleMessage(
                "스타이카 월렛은 탈중앙화 지갑이에요. \n이체 비밀번호는 \"개인키\"이므로 저희 서비스에서는 일체 저장하지 않고 있어요.\n이체 비밀번호를 분실할 시, 계정을 복구할 수 없어요.\n이체 비밀번호를 꼭 안전한 곳에 기록하여 보관해주세요!"),
        "start": MessageLookupByLibrary.simpleMessage("시작하기"),
        "start_staika": MessageLookupByLibrary.simpleMessage("스타이카 시작하기"),
        "subscription": MessageLookupByLibrary.simpleMessage("구독하기"),
        "terms_of_service": MessageLookupByLibrary.simpleMessage("이용약관"),
        "testString": m1,
        "thank_you_for_using":
            MessageLookupByLibrary.simpleMessage("그동안 이용해주셔서 감사합니다.\n다시 만나요!"),
        "token_address_invalid_desc":
            MessageLookupByLibrary.simpleMessage("받는 분 주소에 오류가 있어 진행할 수 없습니다."),
        "total_nft_count": m2,
        "transaction_history": MessageLookupByLibrary.simpleMessage("거래내역"),
        "transaction_in_progress": MessageLookupByLibrary.simpleMessage("전송중"),
        "transaction_same_address_error":
            MessageLookupByLibrary.simpleMessage("같은 주소로 보내기 또는 받기를 할 수 없습니다."),
        "transaction_type_failure": MessageLookupByLibrary.simpleMessage("실패"),
        "transaction_type_fee": MessageLookupByLibrary.simpleMessage("수수료 지불"),
        "transaction_type_in_progress":
            MessageLookupByLibrary.simpleMessage("진행중"),
        "transfer_irreversible": MessageLookupByLibrary.simpleMessage(
            "· 보내기가 완료되면 취소할 수 없습니다. \n· 위 자산을 지원하지 않는 서비스로 보내거나 솔라나 외 다른 블록체인 주소로 보낼 시 자산을 복구할 수 없습니다."),
        "transfer_notification": MessageLookupByLibrary.simpleMessage("입출금 알림"),
        "transfer_password": MessageLookupByLibrary.simpleMessage("이체 비밀번호"),
        "transferable_balance":
            MessageLookupByLibrary.simpleMessage("전송 가능 수량"),
        "try_again_later":
            MessageLookupByLibrary.simpleMessage("잠시 후 다시 시도해 주세요."),
        "try_later": MessageLookupByLibrary.simpleMessage("나중에 다시하기"),
        "under_14_not_allowed": MessageLookupByLibrary.simpleMessage(
            "14세 미만 사용자는 본인인증 서비스를\n이용할 수 없습니다."),
        "unknown": MessageLookupByLibrary.simpleMessage("알수없음"),
        "update": MessageLookupByLibrary.simpleMessage("업데이트하기"),
        "update_notification": MessageLookupByLibrary.simpleMessage("업데이트 알림"),
        "update_word": MessageLookupByLibrary.simpleMessage("업데이트"),
        "user": MessageLookupByLibrary.simpleMessage("사용자"),
        "valid_account": MessageLookupByLibrary.simpleMessage("유효한 계정"),
        "verification_cert_code_title":
            MessageLookupByLibrary.simpleMessage("문자로 전달된 \n인증번호 6자리를 입력해주세요."),
        "verification_code": MessageLookupByLibrary.simpleMessage("인증코드"),
        "verification_code_sent": MessageLookupByLibrary.simpleMessage(
            "입력하신 메일 주소로\n인증코드가 발송 되었습니다."),
        "verification_code_sent_again":
            MessageLookupByLibrary.simpleMessage("인증코드가 재전송 되었습니다."),
        "verification_completed": MessageLookupByLibrary.simpleMessage("인증 완료"),
        "verification_completed_desc": MessageLookupByLibrary.simpleMessage(
            "이전 계좌의 잔액을 새로운 계좌로 최대한  빨리 이체를 진행하겠습니다. \n이체가 완료되면 앱 푸시 알림으로 알려 드리겠습니다.\n이용에 불편을 드려 죄송합니다."),
        "verification_detail_title":
            MessageLookupByLibrary.simpleMessage("본인인증에 필요한\n정보를 입력해주세요."),
        "verification_expired":
            MessageLookupByLibrary.simpleMessage("인증번호가 만료 되었습니다. 다시 시도해 주세요."),
        "verification_needed_before_use": MessageLookupByLibrary.simpleMessage(
            "비밀번호 확인 후 지갑 이용을 하실 수 있으니 사용자 여러분의 이해 부탁드립니다."),
        "verification_needed_title": MessageLookupByLibrary.simpleMessage(
            "안전한 지갑 서비스 사용을 위해\n이체 비밀번호\n를 확인합니다."),
        "verification_terms_title":
            MessageLookupByLibrary.simpleMessage("본인인증에 필요합니다."),
        "version_info": MessageLookupByLibrary.simpleMessage("버전정보"),
        "wait_a_moment": MessageLookupByLibrary.simpleMessage("잠시만 기다려 주세요!"),
        "wallet_address": MessageLookupByLibrary.simpleMessage("지갑 주소"),
        "wallet_created":
            MessageLookupByLibrary.simpleMessage("지갑 개설이 완료되었습니다."),
        "wallet_need_to_be_empty": MessageLookupByLibrary.simpleMessage(
            "가지고 계신 코인을\n모두 소진한 후 탈퇴가 가능합니다."),
        "wallet_no_save_password": MessageLookupByLibrary.simpleMessage(
            "스타이카 월렛은 회원님의 비밀번호를\n저장하지 않기 때문에 비밀번호 찾기 또한\n불가능 합니다. 설정하신 비밀번호는\n반드시 안전하게 보관해 주시길 바랍니다."),
        "want_to_logout": MessageLookupByLibrary.simpleMessage("로그아웃 하시겠습니까?"),
        "welcome_to_staika":
            MessageLookupByLibrary.simpleMessage("환영합니다!\n스타이카입니다. "),
        "wish_to_logout_from_other_device_and_login":
            MessageLookupByLibrary.simpleMessage(
                "다른 기기에 로그인되어 있습니다. 해당 기기의 로그인을 해제 후 로그인 하시겠습니까?"),
        "withdraw": MessageLookupByLibrary.simpleMessage("탈퇴하기"),
        "withdrawal_completed":
            MessageLookupByLibrary.simpleMessage("회원 탈퇴 완료"),
        "withdrawn_account": MessageLookupByLibrary.simpleMessage(
            "탈퇴한 회원의 이메일 주소로는 신규 가입이 불가합니다. 다른 이메일 주소를 사용해 주세요."),
        "yes": MessageLookupByLibrary.simpleMessage("네")
      };
}
