// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class Lang {
  Lang();

  static Lang? _current;

  static Lang get current {
    assert(_current != null,
        'No instance of Lang was loaded. Try to initialize the Lang delegate before accessing Lang.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<Lang> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = Lang();
      Lang._current = instance;

      return instance;
    });
  }

  static Lang of(BuildContext context) {
    final instance = Lang.maybeOf(context);
    assert(instance != null,
        'No instance of Lang present in the widget tree. Did you add Lang.delegate in localizationsDelegates?');
    return instance!;
  }

  static Lang? maybeOf(BuildContext context) {
    return Localizations.of<Lang>(context, Lang);
  }

  /// `마케팅 정보 수신 동의`
  String get accept_marketing_info {
    return Intl.message(
      '마케팅 정보 수신 동의',
      name: 'accept_marketing_info',
      desc: '',
      args: [],
    );
  }

  /// `기존에 가입된 회원정보가 있어 계정 연동이 완료 되었습니다. 연결된 계정은 '계정 정보'에서 확인 가능합니다.`
  String get account_already_exist {
    return Intl.message(
      '기존에 가입된 회원정보가 있어 계정 연동이 완료 되었습니다. 연결된 계정은 \'계정 정보\'에서 확인 가능합니다.',
      name: 'account_already_exist',
      desc: '',
      args: [],
    );
  }

  /// `계정 생성 수수료`
  String get account_creation_fee {
    return Intl.message(
      '계정 생성 수수료',
      name: 'account_creation_fee',
      desc: '',
      args: [],
    );
  }

  /// `계정 정보`
  String get account_info {
    return Intl.message(
      '계정 정보',
      name: 'account_info',
      desc: '',
      args: [],
    );
  }

  /// `추가`
  String get add {
    return Intl.message(
      '추가',
      name: 'add',
      desc: '',
      args: [],
    );
  }

  /// `자주쓰는 주소를 즐겨찾기에 등록해보세요`
  String get add_address_to_favourite {
    return Intl.message(
      '자주쓰는 주소를 즐겨찾기에 등록해보세요',
      name: 'add_address_to_favourite',
      desc: '',
      args: [],
    );
  }

  /// `주소`
  String get address {
    return Intl.message(
      '주소',
      name: 'address',
      desc: '',
      args: [],
    );
  }

  /// `주소가 복사 되었습니다.`
  String get address_copied {
    return Intl.message(
      '주소가 복사 되었습니다.',
      name: 'address_copied',
      desc: '',
      args: [],
    );
  }

  /// `모든 항목 동의하기`
  String get agree_to_all {
    return Intl.message(
      '모든 항목 동의하기',
      name: 'agree_to_all',
      desc: '',
      args: [],
    );
  }

  /// `필수항목 모두 동의하기`
  String get agree_to_required_items {
    return Intl.message(
      '필수항목 모두 동의하기',
      name: 'agree_to_required_items',
      desc: '',
      args: [],
    );
  }

  /// `서비스 이용을 위해\n필수 약관에 동의해주세요.`
  String get agree_to_required_terms {
    return Intl.message(
      '서비스 이용을 위해\n필수 약관에 동의해주세요.',
      name: 'agree_to_required_terms',
      desc: '',
      args: [],
    );
  }

  /// `탈퇴에 최종 동의하십니까?`
  String get agree_to_withdraw {
    return Intl.message(
      '탈퇴에 최종 동의하십니까?',
      name: 'agree_to_withdraw',
      desc: '',
      args: [],
    );
  }

  /// `알림`
  String get alert {
    return Intl.message(
      '알림',
      name: 'alert',
      desc: '',
      args: [],
    );
  }

  /// `스타이카에서 제공하는\n모든 혜택이 사라지게됩니다.\n\n정말 탈퇴 하시겠어요?`
  String get all_benefits_disappear {
    return Intl.message(
      '스타이카에서 제공하는\n모든 혜택이 사라지게됩니다.\n\n정말 탈퇴 하시겠어요?',
      name: 'all_benefits_disappear',
      desc: '',
      args: [],
    );
  }

  /// `사진을 변경하시려면 사진 접근을 허용해주세요.\n지금 설정 하시겠습니까?`
  String get allow_photo_access {
    return Intl.message(
      '사진을 변경하시려면 사진 접근을 허용해주세요.\n지금 설정 하시겠습니까?',
      name: 'allow_photo_access',
      desc: '',
      args: [],
    );
  }

  /// `회원가입이 완료 되었습니다. 이제 스타이카와 함께 편안한\n디지털 자산관리를 시작해보세요.`
  String get asset_management_with_staika {
    return Intl.message(
      '회원가입이 완료 되었습니다. 이제 스타이카와 함께 편안한\n디지털 자산관리를 시작해보세요.',
      name: 'asset_management_with_staika',
      desc: '',
      args: [],
    );
  }

  /// `비공개키 백업하기`
  String get backup_key {
    return Intl.message(
      '비공개키 백업하기',
      name: 'backup_key',
      desc: '',
      args: [],
    );
  }

  /// `잔액`
  String get balance {
    return Intl.message(
      '잔액',
      name: 'balance',
      desc: '',
      args: [],
    );
  }

  /// `거래 후 잔고`
  String get balance_after_transaction {
    return Intl.message(
      '거래 후 잔고',
      name: 'balance_after_transaction',
      desc: '',
      args: [],
    );
  }

  /// `코인 별 잔여 잔고는 아래와 같습니다.`
  String get balance_by_coin {
    return Intl.message(
      '코인 별 잔여 잔고는 아래와 같습니다.',
      name: 'balance_by_coin',
      desc: '',
      args: [],
    );
  }

  /// `블록체인 네트워크의 불안정 혹은 일시적인\n오류로 지갑 생성을 완료할 수 없었습니다. \n죄송하지만 잠시 후 다시 시도해 주세요.`
  String get blockchain_network_error {
    return Intl.message(
      '블록체인 네트워크의 불안정 혹은 일시적인\n오류로 지갑 생성을 완료할 수 없었습니다. \n죄송하지만 잠시 후 다시 시도해 주세요.',
      name: 'blockchain_network_error',
      desc: '',
      args: [],
    );
  }

  /// `소각`
  String get burn {
    return Intl.message(
      '소각',
      name: 'burn',
      desc: '',
      args: [],
    );
  }

  /// `카메라 액세스`
  String get camera_access {
    return Intl.message(
      '카메라 액세스',
      name: 'camera_access',
      desc: '',
      args: [],
    );
  }

  /// `취소`
  String get cancel {
    return Intl.message(
      '취소',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `이메일을 확인할 수 없습니다`
  String get cannot_find_email {
    return Intl.message(
      '이메일을 확인할 수 없습니다',
      name: 'cannot_find_email',
      desc: '',
      args: [],
    );
  }

  /// `설정 > [사용자 이름] > iCloud > 나의 이메일 가리기에서 스타이카 앱을 검색하여 전달 받을 이메일 주소를 활성화한 후 다시 시도해 주세요.`
  String get cannot_find_email_desc {
    return Intl.message(
      '설정 > [사용자 이름] > iCloud > 나의 이메일 가리기에서 스타이카 앱을 검색하여 전달 받을 이메일 주소를 활성화한 후 다시 시도해 주세요.',
      name: 'cannot_find_email_desc',
      desc: '',
      args: [],
    );
  }

  /// `송금할수 없습니다`
  String get cannot_send {
    return Intl.message(
      '송금할수 없습니다',
      name: 'cannot_send',
      desc: '',
      args: [],
    );
  }

  /// `통신사`
  String get carrier {
    return Intl.message(
      '통신사',
      name: 'carrier',
      desc: '',
      args: [],
    );
  }

  /// `탈퇴 전 꼭 확인해주세요.`
  String get check_before_withdraw {
    return Intl.message(
      '탈퇴 전 꼭 확인해주세요.',
      name: 'check_before_withdraw',
      desc: '',
      args: [],
    );
  }

  /// `인터넷 연결을 확인해주세요`
  String get check_internet {
    return Intl.message(
      '인터넷 연결을 확인해주세요',
      name: 'check_internet',
      desc: '',
      args: [],
    );
  }

  /// `컬렉션`
  String get collection {
    return Intl.message(
      '컬렉션',
      name: 'collection',
      desc: '',
      args: [],
    );
  }

  /// `수수료`
  String get commission {
    return Intl.message(
      '수수료',
      name: 'commission',
      desc: '',
      args: [],
    );
  }

  /// `완료`
  String get complete {
    return Intl.message(
      '완료',
      name: 'complete',
      desc: '',
      args: [],
    );
  }

  /// `확인`
  String get confirm {
    return Intl.message(
      '확인',
      name: 'confirm',
      desc: '',
      args: [],
    );
  }

  /// `확인했습니다`
  String get confirmed {
    return Intl.message(
      '확인했습니다',
      name: 'confirmed',
      desc: '',
      args: [],
    );
  }

  /// `아래의 내용을 모두 확인했습니다.`
  String get confirmed_content {
    return Intl.message(
      '아래의 내용을 모두 확인했습니다.',
      name: 'confirmed_content',
      desc: '',
      args: [],
    );
  }

  /// `비밀번호 등록 전에 꼭 확인하세요!`
  String get confirm_password_before_create {
    return Intl.message(
      '비밀번호 등록 전에 꼭 확인하세요!',
      name: 'confirm_password_before_create',
      desc: '',
      args: [],
    );
  }

  /// `안전한 지갑 사용을 위해\n이체 비밀번호\n를 확인합니다.`
  String get confirm_password_for_safety {
    return Intl.message(
      '안전한 지갑 사용을 위해\n이체 비밀번호\n를 확인합니다.',
      name: 'confirm_password_for_safety',
      desc: '',
      args: [],
    );
  }

  /// `받는 사람을 확인해주세요`
  String get confirm_recipient {
    return Intl.message(
      '받는 사람을 확인해주세요',
      name: 'confirm_recipient',
      desc: '',
      args: [],
    );
  }

  /// `이체 비밀번호 확인`
  String get confirm_transfer_password {
    return Intl.message(
      '이체 비밀번호 확인',
      name: 'confirm_transfer_password',
      desc: '',
      args: [],
    );
  }

  /// `그렇다면 저희가 연락 가능한\n이메일 주소를 입력해주세요.`
  String get contactable_email {
    return Intl.message(
      '그렇다면 저희가 연락 가능한\n이메일 주소를 입력해주세요.',
      name: 'contactable_email',
      desc: '',
      args: [],
    );
  }

  /// `주소 복사`
  String get copy_address {
    return Intl.message(
      '주소 복사',
      name: 'copy_address',
      desc: '',
      args: [],
    );
  }

  /// `클립보드 복사`
  String get copy_clipboard {
    return Intl.message(
      '클립보드 복사',
      name: 'copy_clipboard',
      desc: '',
      args: [],
    );
  }

  /// `지갑을 만들고 있습니다.`
  String get creating_wallet {
    return Intl.message(
      '지갑을 만들고 있습니다.',
      name: 'creating_wallet',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, zero{달러} other{달러}}`
  String currency_dollar(num count) {
    return Intl.plural(
      count,
      zero: '달러',
      other: '달러',
      name: 'currency_dollar',
      desc: '',
      args: [count],
    );
  }

  /// `원`
  String get currency_won {
    return Intl.message(
      '원',
      name: 'currency_won',
      desc: '',
      args: [],
    );
  }

  /// `생년월일`
  String get date_of_birth {
    return Intl.message(
      '생년월일',
      name: 'date_of_birth',
      desc: '',
      args: [],
    );
  }

  /// `내국인`
  String get domestic {
    return Intl.message(
      '내국인',
      name: 'domestic',
      desc: '',
      args: [],
    );
  }

  /// `쉽고 간편한 회원가입`
  String get easy_sign_up {
    return Intl.message(
      '쉽고 간편한 회원가입',
      name: 'easy_sign_up',
      desc: '',
      args: [],
    );
  }

  /// `수정 하기`
  String get edit {
    return Intl.message(
      '수정 하기',
      name: 'edit',
      desc: '',
      args: [],
    );
  }

  /// `이메일 주소`
  String get email_address {
    return Intl.message(
      '이메일 주소',
      name: 'email_address',
      desc: '',
      args: [],
    );
  }

  /// `QR코드를 스캔하려면 카메라 액세스를 활성화해야 합니다.\n지금 설정 하시겠습니까?`
  String get enable_camera_for_qr {
    return Intl.message(
      'QR코드를 스캔하려면 카메라 액세스를 활성화해야 합니다.\n지금 설정 하시겠습니까?',
      name: 'enable_camera_for_qr',
      desc: '',
      args: [],
    );
  }

  /// `주소 입력`
  String get enter_address {
    return Intl.message(
      '주소 입력',
      name: 'enter_address',
      desc: '',
      args: [],
    );
  }

  /// `주소와 즐겨찾기명을 입력해 주세요`
  String get enter_address_and_favourite_name {
    return Intl.message(
      '주소와 즐겨찾기명을 입력해 주세요',
      name: 'enter_address_and_favourite_name',
      desc: '',
      args: [],
    );
  }

  /// `이메일 다시 입력하기`
  String get enter_email_again {
    return Intl.message(
      '이메일 다시 입력하기',
      name: 'enter_email_again',
      desc: '',
      args: [],
    );
  }

  /// `친구 초대코드 입력하러가기 >>`
  String get enter_invitation_code {
    return Intl.message(
      '친구 초대코드 입력하러가기 >>',
      name: 'enter_invitation_code',
      desc: '',
      args: [],
    );
  }

  /// `이름을 입력해주세요`
  String get enter_name {
    return Intl.message(
      '이름을 입력해주세요',
      name: 'enter_name',
      desc: '',
      args: [],
    );
  }

  /// `받는 주소를 입력해주세요`
  String get enter_receiving_address {
    return Intl.message(
      '받는 주소를 입력해주세요',
      name: 'enter_receiving_address',
      desc: '',
      args: [],
    );
  }

  /// `이체 비밀번호를 입력해주세요`
  String get enter_transfer_password {
    return Intl.message(
      '이체 비밀번호를 입력해주세요',
      name: 'enter_transfer_password',
      desc: '',
      args: [],
    );
  }

  /// `사용자를 입력해주세요`
  String get enter_user {
    return Intl.message(
      '사용자를 입력해주세요',
      name: 'enter_user',
      desc: '',
      args: [],
    );
  }

  /// `인증코드 입력`
  String get enter_verification_code {
    return Intl.message(
      '인증코드 입력',
      name: 'enter_verification_code',
      desc: '',
      args: [],
    );
  }

  /// `-없이 입력`
  String get enter_without_hyphenes {
    return Intl.message(
      '-없이 입력',
      name: 'enter_without_hyphenes',
      desc: '',
      args: [],
    );
  }

  /// `예상 전송 수수료`
  String get estimated_transaction_fee {
    return Intl.message(
      '예상 전송 수수료',
      name: 'estimated_transaction_fee',
      desc: '',
      args: [],
    );
  }

  /// `이벤트를 준비중입니다. \n조금만 기다려주세요!`
  String get event_in_preparation {
    return Intl.message(
      '이벤트를 준비중입니다. \n조금만 기다려주세요!',
      name: 'event_in_preparation',
      desc: '',
      args: [],
    );
  }

  /// `해당 파일은 업로드 제한 용량을 초과하였습니다.`
  String get exceeded_file_size {
    return Intl.message(
      '해당 파일은 업로드 제한 용량을 초과하였습니다.',
      name: 'exceeded_file_size',
      desc: '',
      args: [],
    );
  }

  /// `종료`
  String get exit {
    return Intl.message(
      '종료',
      name: 'exit',
      desc: '',
      args: [],
    );
  }

  /// `즐겨찾기`
  String get favourite {
    return Intl.message(
      '즐겨찾기',
      name: 'favourite',
      desc: '',
      args: [],
    );
  }

  /// `즐겨찾기가 추가 되었습니다.`
  String get favourite_added {
    return Intl.message(
      '즐겨찾기가 추가 되었습니다.',
      name: 'favourite_added',
      desc: '',
      args: [],
    );
  }

  /// `즐겨찾기명`
  String get favourite_name {
    return Intl.message(
      '즐겨찾기명',
      name: 'favourite_name',
      desc: '',
      args: [],
    );
  }

  /// `즐겨찾기가 해제 되었습니다.`
  String get favourite_removed {
    return Intl.message(
      '즐겨찾기가 해제 되었습니다.',
      name: 'favourite_removed',
      desc: '',
      args: [],
    );
  }

  /// `수수료`
  String get fee {
    return Intl.message(
      '수수료',
      name: 'fee',
      desc: '',
      args: [],
    );
  }

  /// `여성`
  String get female {
    return Intl.message(
      '여성',
      name: 'female',
      desc: '',
      args: [],
    );
  }

  /// `외국인`
  String get foreign {
    return Intl.message(
      '외국인',
      name: 'foreign',
      desc: '',
      args: [],
    );
  }

  /// `탈퇴 후 14일 이내 로그인 시\n기존 회원정보 계정으로 복구됩니다.\n복구를 하시겠습니까? `
  String get fortnight_login_recover_account {
    return Intl.message(
      '탈퇴 후 14일 이내 로그인 시\n기존 회원정보 계정으로 복구됩니다.\n복구를 하시겠습니까? ',
      name: 'fortnight_login_recover_account',
      desc: '',
      args: [],
    );
  }

  /// `성별`
  String get gender {
    return Intl.message(
      '성별',
      name: 'gender',
      desc: '',
      args: [],
    );
  }

  /// `본인인증`
  String get identity_verification {
    return Intl.message(
      '본인인증',
      name: 'identity_verification',
      desc: '',
      args: [],
    );
  }

  /// `본인인증이 완료되었습니다.`
  String get identity_verification_completed {
    return Intl.message(
      '본인인증이 완료되었습니다.',
      name: 'identity_verification_completed',
      desc: '',
      args: [],
    );
  }

  /// `비밀번호가 틀렸습니다.`
  String get incorrect_password {
    return Intl.message(
      '비밀번호가 틀렸습니다.',
      name: 'incorrect_password',
      desc: '',
      args: [],
    );
  }

  /// `이체 비밀번호가 틀렸습니다. \n재입력해주세요.`
  String get incorrect_password_reenter {
    return Intl.message(
      '이체 비밀번호가 틀렸습니다. \n재입력해주세요.',
      name: 'incorrect_password_reenter',
      desc: '',
      args: [],
    );
  }

  /// `3자 이상 입력해주세요.`
  String get insufficient_char {
    return Intl.message(
      '3자 이상 입력해주세요.',
      name: 'insufficient_char',
      desc: '',
      args: [],
    );
  }

  /// `수수료 부족으로 진행할 수 없습니다. `
  String get insufficient_fee {
    return Intl.message(
      '수수료 부족으로 진행할 수 없습니다. ',
      name: 'insufficient_fee',
      desc: '',
      args: [],
    );
  }

  /// `수수료로 지급할 SOL 잔액이 부족합니다.`
  String get insufficient_sol_balance {
    return Intl.message(
      '수수료로 지급할 SOL 잔액이 부족합니다.',
      name: 'insufficient_sol_balance',
      desc: '',
      args: [],
    );
  }

  /// `사용중`
  String get in_use {
    return Intl.message(
      '사용중',
      name: 'in_use',
      desc: '',
      args: [],
    );
  }

  /// `복사했습니다.`
  String get key_copied {
    return Intl.message(
      '복사했습니다.',
      name: 'key_copied',
      desc: '',
      args: [],
    );
  }

  /// `지갑 비공개키가 손상되어 계좌 지갑을  재발행해야 합니다. `
  String get key_malformed {
    return Intl.message(
      '지갑 비공개키가 손상되어 계좌 지갑을  재발행해야 합니다. ',
      name: 'key_malformed',
      desc: '',
      args: [],
    );
  }

  /// `이체 비밀번호가 정상 인증되었습니다.\n안전하게 지갑을 이용하실 수 있습니다.`
  String get key_verified {
    return Intl.message(
      '이체 비밀번호가 정상 인증되었습니다.\n안전하게 지갑을 이용하실 수 있습니다.',
      name: 'key_verified',
      desc: '',
      args: [],
    );
  }

  /// `나중에`
  String get later {
    return Intl.message(
      '나중에',
      name: 'later',
      desc: '',
      args: [],
    );
  }

  /// `토큰 락업은 상세 정보를 제공하지 않습니다.`
  String get locked_up_token_no_detail {
    return Intl.message(
      '토큰 락업은 상세 정보를 제공하지 않습니다.',
      name: 'locked_up_token_no_detail',
      desc: '',
      args: [],
    );
  }

  /// `동일한 아이디로 중복 로그인하여 사용 중인 다른 기기는 자동 로그아웃 처리 되었습니다.`
  String get logged_in_another_device {
    return Intl.message(
      '동일한 아이디로 중복 로그인하여 사용 중인 다른 기기는 자동 로그아웃 처리 되었습니다.',
      name: 'logged_in_another_device',
      desc: '',
      args: [],
    );
  }

  /// `로그인에 실패하였습니다.`
  String get login_failed {
    return Intl.message(
      '로그인에 실패하였습니다.',
      name: 'login_failed',
      desc: '',
      args: [],
    );
  }

  /// `Apple로 로그인`
  String get login_with_apple {
    return Intl.message(
      'Apple로 로그인',
      name: 'login_with_apple',
      desc: '',
      args: [],
    );
  }

  /// `Google로 로그인`
  String get login_with_google {
    return Intl.message(
      'Google로 로그인',
      name: 'login_with_google',
      desc: '',
      args: [],
    );
  }

  /// `로그아웃`
  String get logout {
    return Intl.message(
      '로그아웃',
      name: 'logout',
      desc: '',
      args: [],
    );
  }

  /// `코인`
  String get main_tab_menu_coin {
    return Intl.message(
      '코인',
      name: 'main_tab_menu_coin',
      desc: '',
      args: [],
    );
  }

  /// `이벤트`
  String get main_tab_menu_event {
    return Intl.message(
      '이벤트',
      name: 'main_tab_menu_event',
      desc: '',
      args: [],
    );
  }

  /// `이용에 불편을 드려 죄송합니다.`
  String get maintenance_desc {
    return Intl.message(
      '이용에 불편을 드려 죄송합니다.',
      name: 'maintenance_desc',
      desc: '',
      args: [],
    );
  }

  /// `서비스 점검중 입니다.`
  String get maintenance_title {
    return Intl.message(
      '서비스 점검중 입니다.',
      name: 'maintenance_title',
      desc: '',
      args: [],
    );
  }

  /// `남성`
  String get male {
    return Intl.message(
      '남성',
      name: 'male',
      desc: '',
      args: [],
    );
  }

  /// `마케팅 동의`
  String get marketing_consent {
    return Intl.message(
      '마케팅 동의',
      name: 'marketing_consent',
      desc: '',
      args: [],
    );
  }

  /// `회원`
  String get member {
    return Intl.message(
      '회원',
      name: 'member',
      desc: '',
      args: [],
    );
  }

  /// `최신 버전이 출시되었습니다.\n업데이트 후 이용해 주시기 바랍니다.`
  String get minimum_update {
    return Intl.message(
      '최신 버전이 출시되었습니다.\n업데이트 후 이용해 주시기 바랍니다.',
      name: 'minimum_update',
      desc: '',
      args: [],
    );
  }

  /// `발행`
  String get mint {
    return Intl.message(
      '발행',
      name: 'mint',
      desc: '',
      args: [],
    );
  }

  /// `3자 이상 입력해주세요.`
  String get more_char {
    return Intl.message(
      '3자 이상 입력해주세요.',
      name: 'more_char',
      desc: '',
      args: [],
    );
  }

  /// `코인을 보내기 위해서는\n본인인증이 필요하여\n인증페이지로 이동합니다.`
  String get move_to_verification_desc {
    return Intl.message(
      '코인을 보내기 위해서는\n본인인증이 필요하여\n인증페이지로 이동합니다.',
      name: 'move_to_verification_desc',
      desc: '',
      args: [],
    );
  }

  /// `이름`
  String get name {
    return Intl.message(
      '이름',
      name: 'name',
      desc: '',
      args: [],
    );
  }

  /// `국적`
  String get nationality {
    return Intl.message(
      '국적',
      name: 'nationality',
      desc: '',
      args: [],
    );
  }

  /// `기존 지갑의 잔액은 안전하게 보관 후\n새 지갑으로 이체될 예정입니다. \n확인을 누르시면 새 지갑 발행을 하실 수 있습니다.`
  String get need_to_recreate_wallet {
    return Intl.message(
      '기존 지갑의 잔액은 안전하게 보관 후\n새 지갑으로 이체될 예정입니다. \n확인을 누르시면 새 지갑 발행을 하실 수 있습니다.',
      name: 'need_to_recreate_wallet',
      desc: '',
      args: [],
    );
  }

  /// `업데이트가 필요합니다.`
  String get need_update {
    return Intl.message(
      '업데이트가 필요합니다.',
      name: 'need_update',
      desc: '',
      args: [],
    );
  }

  /// `앱을 원활하게 사용하기 위해서\n업데이트가 필요합니다.`
  String get need_update_desc {
    return Intl.message(
      '앱을 원활하게 사용하기 위해서\n업데이트가 필요합니다.',
      name: 'need_update_desc',
      desc: '',
      args: [],
    );
  }

  /// `본인인증이 필요합니다`
  String get need_verification {
    return Intl.message(
      '본인인증이 필요합니다',
      name: 'need_verification',
      desc: '',
      args: [],
    );
  }

  /// `비공개키를 절대 공유하지 마세요!`
  String get never_share_key {
    return Intl.message(
      '비공개키를 절대 공유하지 마세요!',
      name: 'never_share_key',
      desc: '',
      args: [],
    );
  }

  /// `누군가 귀하의 비공개키를 알면 귀하의 계정을\n완벽하게 제어할 수 있습니다.`
  String get never_share_key_desc {
    return Intl.message(
      '누군가 귀하의 비공개키를 알면 귀하의 계정을\n완벽하게 제어할 수 있습니다.',
      name: 'never_share_key_desc',
      desc: '',
      args: [],
    );
  }

  /// `신규 앱 & 이벤트 알림`
  String get news_event_notification {
    return Intl.message(
      '신규 앱 & 이벤트 알림',
      name: 'news_event_notification',
      desc: '',
      args: [],
    );
  }

  /// `다음`
  String get next {
    return Intl.message(
      '다음',
      name: 'next',
      desc: '',
      args: [],
    );
  }

  /// `NFT 콜랙터블`
  String get nft_collectable {
    return Intl.message(
      'NFT 콜랙터블',
      name: 'nft_collectable',
      desc: '',
      args: [],
    );
  }

  /// `NFT 설명`
  String get nft_description {
    return Intl.message(
      'NFT 설명',
      name: 'nft_description',
      desc: '',
      args: [],
    );
  }

  /// `NFT 거래내역`
  String get nft_transactions {
    return Intl.message(
      'NFT 거래내역',
      name: 'nft_transactions',
      desc: '',
      args: [],
    );
  }

  /// `NFT를 전송하시겠습니까?`
  String get nft_transfer_confirm_title {
    return Intl.message(
      'NFT를 전송하시겠습니까?',
      name: 'nft_transfer_confirm_title',
      desc: '',
      args: [],
    );
  }

  /// `회원명은 최소 2자 이상 입력해주세요.`
  String get nickname_more_char {
    return Intl.message(
      '회원명은 최소 2자 이상 입력해주세요.',
      name: 'nickname_more_char',
      desc: '',
      args: [],
    );
  }

  /// `아니요`
  String get no {
    return Intl.message(
      '아니요',
      name: 'no',
      desc: '',
      args: [],
    );
  }

  /// `받는 분께서 토큰 계정을 가지고 있지 않아 계정 생성 비용이 발생하며, 이를 이해하고 진행을 원합니다.`
  String get no_account_fee_desc {
    return Intl.message(
      '받는 분께서 토큰 계정을 가지고 있지 않아 계정 생성 비용이 발생하며, 이를 이해하고 진행을 원합니다.',
      name: 'no_account_fee_desc',
      desc: '',
      args: [],
    );
  }

  /// `변경점 없음`
  String get no_change {
    return Intl.message(
      '변경점 없음',
      name: 'no_change',
      desc: '',
      args: [],
    );
  }

  /// `DeviceId가 없습니다`
  String get no_device_id {
    return Intl.message(
      'DeviceId가 없습니다',
      name: 'no_device_id',
      desc: '',
      args: [],
    );
  }

  /// `NFT가 없습니다.`
  String get no_nfts {
    return Intl.message(
      'NFT가 없습니다.',
      name: 'no_nfts',
      desc: '',
      args: [],
    );
  }

  /// `NFT 거래내역이 없습니다.`
  String get no_nft_transaction {
    return Intl.message(
      'NFT 거래내역이 없습니다.',
      name: 'no_nft_transaction',
      desc: '',
      args: [],
    );
  }

  /// `선택 된 사진이 없습니다.`
  String get no_photo_picked {
    return Intl.message(
      '선택 된 사진이 없습니다.',
      name: 'no_photo_picked',
      desc: '',
      args: [],
    );
  }

  /// `최근목록이 없습니다.`
  String get no_recent_list {
    return Intl.message(
      '최근목록이 없습니다.',
      name: 'no_recent_list',
      desc: '',
      args: [],
    );
  }

  /// `검색결과가 없습니다.`
  String get no_search_result {
    return Intl.message(
      '검색결과가 없습니다.',
      name: 'no_search_result',
      desc: '',
      args: [],
    );
  }

  /// `공지사항`
  String get notice {
    return Intl.message(
      '공지사항',
      name: 'notice',
      desc: '',
      args: [],
    );
  }

  /// `알림`
  String get notifications {
    return Intl.message(
      '알림',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `거래내역이 없습니다.`
  String get no_transaction {
    return Intl.message(
      '거래내역이 없습니다.',
      name: 'no_transaction',
      desc: '',
      args: [],
    );
  }

  /// `앗! 소셜 로그인 이메일 공유를\n원치 않으셨군요. `
  String get not_want_to_share_email {
    return Intl.message(
      '앗! 소셜 로그인 이메일 공유를\n원치 않으셨군요. ',
      name: 'not_want_to_share_email',
      desc: '',
      args: [],
    );
  }

  /// `유저 정보가 없습니다.`
  String get no_user_information {
    return Intl.message(
      '유저 정보가 없습니다.',
      name: 'no_user_information',
      desc: '',
      args: [],
    );
  }

  /// `wallet 존재안함`
  String get no_wallet {
    return Intl.message(
      'wallet 존재안함',
      name: 'no_wallet',
      desc: '',
      args: [],
    );
  }

  /// `지갑 없음 에러 `
  String get no_wallet_error {
    return Intl.message(
      '지갑 없음 에러 ',
      name: 'no_wallet_error',
      desc: '',
      args: [],
    );
  }

  /// `선택`
  String get optional {
    return Intl.message(
      '선택',
      name: 'optional',
      desc: '',
      args: [],
    );
  }

  /// `비밀번호가 일치하지 않습니다.`
  String get password_not_matched {
    return Intl.message(
      '비밀번호가 일치하지 않습니다.',
      name: 'password_not_matched',
      desc: '',
      args: [],
    );
  }

  /// `스타이카 월렛은 회원님의 비밀번호를\n저장하지 않기 때문에 비밀번호 찾기 또한\n불가능 합니다. 설정하신 비밀번호는\n반드시 안전하게 보관해 주시길 바랍니다.`
  String get password_not_stored {
    return Intl.message(
      '스타이카 월렛은 회원님의 비밀번호를\n저장하지 않기 때문에 비밀번호 찾기 또한\n불가능 합니다. 설정하신 비밀번호는\n반드시 안전하게 보관해 주시길 바랍니다.',
      name: 'password_not_stored',
      desc: '',
      args: [],
    );
  }

  /// `8~16자로 영문, 숫자, 특수문자를 조합해주세요.`
  String get password_validation_info {
    return Intl.message(
      '8~16자로 영문, 숫자, 특수문자를 조합해주세요.',
      name: 'password_validation_info',
      desc: '',
      args: [],
    );
  }

  /// `주소 붙여넣기`
  String get paste_address {
    return Intl.message(
      '주소 붙여넣기',
      name: 'paste_address',
      desc: '',
      args: [],
    );
  }

  /// `전화번호`
  String get phone_number {
    return Intl.message(
      '전화번호',
      name: 'phone_number',
      desc: '',
      args: [],
    );
  }

  /// `사진 엑세스`
  String get photo_access {
    return Intl.message(
      '사진 엑세스',
      name: 'photo_access',
      desc: '',
      args: [],
    );
  }

  /// `서비스`
  String get platform {
    return Intl.message(
      '서비스',
      name: 'platform',
      desc: '',
      args: [],
    );
  }

  /// `꼭, 확인해주세요!`
  String get please_check {
    return Intl.message(
      '꼭, 확인해주세요!',
      name: 'please_check',
      desc: '',
      args: [],
    );
  }

  /// `확인해주세요`
  String get please_confirm {
    return Intl.message(
      '확인해주세요',
      name: 'please_confirm',
      desc: '',
      args: [],
    );
  }

  /// `위 내용을 인지했다면 ‘확인했습니다’를 입력해주세요`
  String get please_enter_confirmed {
    return Intl.message(
      '위 내용을 인지했다면 ‘확인했습니다’를 입력해주세요',
      name: 'please_enter_confirmed',
      desc: '',
      args: [],
    );
  }

  /// `개인정보 처리방침`
  String get privacy_policy {
    return Intl.message(
      '개인정보 처리방침',
      name: 'privacy_policy',
      desc: '',
      args: [],
    );
  }

  /// `계정 복구 진행`
  String get proceed_account_restoration {
    return Intl.message(
      '계정 복구 진행',
      name: 'proceed_account_restoration',
      desc: '',
      args: [],
    );
  }

  /// `빠르고 안전한 디지털 자산 송금`
  String get quick_transaction {
    return Intl.message(
      '빠르고 안전한 디지털 자산 송금',
      name: 'quick_transaction',
      desc: '',
      args: [],
    );
  }

  /// `받기`
  String get receive {
    return Intl.message(
      '받기',
      name: 'receive',
      desc: '',
      args: [],
    );
  }

  /// `최근`
  String get recent {
    return Intl.message(
      '최근',
      name: 'recent',
      desc: '',
      args: [],
    );
  }

  /// `받는 사람`
  String get recipient {
    return Intl.message(
      '받는 사람',
      name: 'recipient',
      desc: '',
      args: [],
    );
  }

  /// `최신 버전이 출시되었습니다.\n지금 업데이트 하시겠습니까?`
  String get recommend_update {
    return Intl.message(
      '최신 버전이 출시되었습니다.\n지금 업데이트 하시겠습니까?',
      name: 'recommend_update',
      desc: '',
      args: [],
    );
  }

  /// `기존 회원정보로 계정이 복구됩니다.`
  String get recover_account {
    return Intl.message(
      '기존 회원정보로 계정이 복구됩니다.',
      name: 'recover_account',
      desc: '',
      args: [],
    );
  }

  /// `안전한 지갑 사용을 위해\n이체 비밀번호를\n등록해주세요. `
  String get register_password_for_safety {
    return Intl.message(
      '안전한 지갑 사용을 위해\n이체 비밀번호를\n등록해주세요. ',
      name: 'register_password_for_safety',
      desc: '',
      args: [],
    );
  }

  /// `회원 탈퇴 신청`
  String get request_withdrawal {
    return Intl.message(
      '회원 탈퇴 신청',
      name: 'request_withdrawal',
      desc: '',
      args: [],
    );
  }

  /// `필수`
  String get required {
    return Intl.message(
      '필수',
      name: 'required',
      desc: '',
      args: [],
    );
  }

  /// `재전송`
  String get resend {
    return Intl.message(
      '재전송',
      name: 'resend',
      desc: '',
      args: [],
    );
  }

  /// `초기화`
  String get reset {
    return Intl.message(
      '초기화',
      name: 'reset',
      desc: '',
      args: [],
    );
  }

  /// `재시도`
  String get retry {
    return Intl.message(
      '재시도',
      name: 'retry',
      desc: '',
      args: [],
    );
  }

  /// `QR코드를 스캔하세요`
  String get scan_qr {
    return Intl.message(
      'QR코드를 스캔하세요',
      name: 'scan_qr',
      desc: '',
      args: [],
    );
  }

  /// `회원 검색`
  String get search_member {
    return Intl.message(
      '회원 검색',
      name: 'search_member',
      desc: '',
      args: [],
    );
  }

  /// `편안한 마음 편안한 디지털 자산 관리`
  String get secure_asset_management {
    return Intl.message(
      '편안한 마음 편안한 디지털 자산 관리',
      name: 'secure_asset_management',
      desc: '',
      args: [],
    );
  }

  /// `통신사 선택`
  String get select_carrier {
    return Intl.message(
      '통신사 선택',
      name: 'select_carrier',
      desc: '',
      args: [],
    );
  }

  /// `표시 통화 선택`
  String get select_display_currency {
    return Intl.message(
      '표시 통화 선택',
      name: 'select_display_currency',
      desc: '',
      args: [],
    );
  }

  /// `언어 선택`
  String get select_language {
    return Intl.message(
      '언어 선택',
      name: 'select_language',
      desc: '',
      args: [],
    );
  }

  /// `보내기`
  String get send {
    return Intl.message(
      '보내기',
      name: 'send',
      desc: '',
      args: [],
    );
  }

  /// `보내기 신청 실패`
  String get send_request_fail {
    return Intl.message(
      '보내기 신청 실패',
      name: 'send_request_fail',
      desc: '',
      args: [],
    );
  }

  /// `보내기 신청 완료`
  String get send_request_success {
    return Intl.message(
      '보내기 신청 완료',
      name: 'send_request_success',
      desc: '',
      args: [],
    );
  }

  /// `코인을 송금하시겠습니까?`
  String get send_token_confirmation {
    return Intl.message(
      '코인을 송금하시겠습니까?',
      name: 'send_token_confirmation',
      desc: '',
      args: [],
    );
  }

  /// `인증 코드 발송`
  String get send_verification_code {
    return Intl.message(
      '인증 코드 발송',
      name: 'send_verification_code',
      desc: '',
      args: [],
    );
  }

  /// `설정`
  String get settings {
    return Intl.message(
      '설정',
      name: 'settings',
      desc: '',
      args: [],
    );
  }

  /// `주소 공유`
  String get share_address {
    return Intl.message(
      '주소 공유',
      name: 'share_address',
      desc: '',
      args: [],
    );
  }

  /// `회원가입이 완료 되었습니다.`
  String get sign_up_completed {
    return Intl.message(
      '회원가입이 완료 되었습니다.',
      name: 'sign_up_completed',
      desc: '',
      args: [],
    );
  }

  /// `건너뛰기`
  String get skip {
    return Intl.message(
      '건너뛰기',
      name: 'skip',
      desc: '',
      args: [],
    );
  }

  /// `SNS로그인`
  String get sns_login {
    return Intl.message(
      'SNS로그인',
      name: 'sns_login',
      desc: '',
      args: [],
    );
  }

  /// `스타이카 월렛은 탈중앙화 지갑이에요. \n이체 비밀번호는 "개인키"이므로 저희 서비스에서는 일체 저장하지 않고 있어요.\n이체 비밀번호를 분실할 시, 계정을 복구할 수 없어요.\n이체 비밀번호를 꼭 안전한 곳에 기록하여 보관해주세요!`
  String get staika_wallet_decentralised_password_not_saved {
    return Intl.message(
      '스타이카 월렛은 탈중앙화 지갑이에요. \n이체 비밀번호는 "개인키"이므로 저희 서비스에서는 일체 저장하지 않고 있어요.\n이체 비밀번호를 분실할 시, 계정을 복구할 수 없어요.\n이체 비밀번호를 꼭 안전한 곳에 기록하여 보관해주세요!',
      name: 'staika_wallet_decentralised_password_not_saved',
      desc: '',
      args: [],
    );
  }

  /// `시작하기`
  String get start {
    return Intl.message(
      '시작하기',
      name: 'start',
      desc: '',
      args: [],
    );
  }

  /// `스타이카 시작하기`
  String get start_staika {
    return Intl.message(
      '스타이카 시작하기',
      name: 'start_staika',
      desc: '',
      args: [],
    );
  }

  /// `구독하기`
  String get subscription {
    return Intl.message(
      '구독하기',
      name: 'subscription',
      desc: '',
      args: [],
    );
  }

  /// `이용약관`
  String get terms_of_service {
    return Intl.message(
      '이용약관',
      name: 'terms_of_service',
      desc: '',
      args: [],
    );
  }

  /// `테스트 문자 {testVar}`
  String testString(Object testVar) {
    return Intl.message(
      '테스트 문자 $testVar',
      name: 'testString',
      desc: '',
      args: [testVar],
    );
  }

  /// `그동안 이용해주셔서 감사합니다.\n다시 만나요!`
  String get thank_you_for_using {
    return Intl.message(
      '그동안 이용해주셔서 감사합니다.\n다시 만나요!',
      name: 'thank_you_for_using',
      desc: '',
      args: [],
    );
  }

  /// `받는 분 주소에 오류가 있어 진행할 수 없습니다.`
  String get token_address_invalid_desc {
    return Intl.message(
      '받는 분 주소에 오류가 있어 진행할 수 없습니다.',
      name: 'token_address_invalid_desc',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, zero{총 {count}개} other{총 {count}개}}`
  String total_nft_count(num count) {
    return Intl.plural(
      count,
      zero: '총 $count개',
      other: '총 $count개',
      name: 'total_nft_count',
      desc: '',
      args: [count],
    );
  }

  /// `거래내역`
  String get transaction_history {
    return Intl.message(
      '거래내역',
      name: 'transaction_history',
      desc: '',
      args: [],
    );
  }

  /// `전송중`
  String get transaction_in_progress {
    return Intl.message(
      '전송중',
      name: 'transaction_in_progress',
      desc: '',
      args: [],
    );
  }

  /// `같은 주소로 보내기 또는 받기를 할 수 없습니다.`
  String get transaction_same_address_error {
    return Intl.message(
      '같은 주소로 보내기 또는 받기를 할 수 없습니다.',
      name: 'transaction_same_address_error',
      desc: '',
      args: [],
    );
  }

  /// `실패`
  String get transaction_type_failure {
    return Intl.message(
      '실패',
      name: 'transaction_type_failure',
      desc: '',
      args: [],
    );
  }

  /// `수수료 지불`
  String get transaction_type_fee {
    return Intl.message(
      '수수료 지불',
      name: 'transaction_type_fee',
      desc: '',
      args: [],
    );
  }

  /// `진행중`
  String get transaction_type_in_progress {
    return Intl.message(
      '진행중',
      name: 'transaction_type_in_progress',
      desc: '',
      args: [],
    );
  }

  /// `전송 가능 수량`
  String get transferable_balance {
    return Intl.message(
      '전송 가능 수량',
      name: 'transferable_balance',
      desc: '',
      args: [],
    );
  }

  /// `· 보내기가 완료되면 취소할 수 없습니다. \n· 위 자산을 지원하지 않는 서비스로 보내거나 솔라나 외 다른 블록체인 주소로 보낼 시 자산을 복구할 수 없습니다.`
  String get transfer_irreversible {
    return Intl.message(
      '· 보내기가 완료되면 취소할 수 없습니다. \n· 위 자산을 지원하지 않는 서비스로 보내거나 솔라나 외 다른 블록체인 주소로 보낼 시 자산을 복구할 수 없습니다.',
      name: 'transfer_irreversible',
      desc: '',
      args: [],
    );
  }

  /// `입출금 알림`
  String get transfer_notification {
    return Intl.message(
      '입출금 알림',
      name: 'transfer_notification',
      desc: '',
      args: [],
    );
  }

  /// `이체 비밀번호`
  String get transfer_password {
    return Intl.message(
      '이체 비밀번호',
      name: 'transfer_password',
      desc: '',
      args: [],
    );
  }

  /// `잠시 후 다시 시도해 주세요.`
  String get try_again_later {
    return Intl.message(
      '잠시 후 다시 시도해 주세요.',
      name: 'try_again_later',
      desc: '',
      args: [],
    );
  }

  /// `나중에 다시하기`
  String get try_later {
    return Intl.message(
      '나중에 다시하기',
      name: 'try_later',
      desc: '',
      args: [],
    );
  }

  /// `14세 미만 사용자는 본인인증 서비스를\n이용할 수 없습니다.`
  String get under_14_not_allowed {
    return Intl.message(
      '14세 미만 사용자는 본인인증 서비스를\n이용할 수 없습니다.',
      name: 'under_14_not_allowed',
      desc: '',
      args: [],
    );
  }

  /// `알수없음`
  String get unknown {
    return Intl.message(
      '알수없음',
      name: 'unknown',
      desc: '',
      args: [],
    );
  }

  /// `업데이트하기`
  String get update {
    return Intl.message(
      '업데이트하기',
      name: 'update',
      desc: '',
      args: [],
    );
  }

  /// `업데이트 알림`
  String get update_notification {
    return Intl.message(
      '업데이트 알림',
      name: 'update_notification',
      desc: '',
      args: [],
    );
  }

  /// `업데이트`
  String get update_word {
    return Intl.message(
      '업데이트',
      name: 'update_word',
      desc: '',
      args: [],
    );
  }

  /// `사용자`
  String get user {
    return Intl.message(
      '사용자',
      name: 'user',
      desc: '',
      args: [],
    );
  }

  /// `유효한 계정`
  String get valid_account {
    return Intl.message(
      '유효한 계정',
      name: 'valid_account',
      desc: '',
      args: [],
    );
  }

  /// `문자로 전달된 \n인증번호 6자리를 입력해주세요.`
  String get verification_cert_code_title {
    return Intl.message(
      '문자로 전달된 \n인증번호 6자리를 입력해주세요.',
      name: 'verification_cert_code_title',
      desc: '인증번호 입력 화면',
      args: [],
    );
  }

  /// `인증코드`
  String get verification_code {
    return Intl.message(
      '인증코드',
      name: 'verification_code',
      desc: '',
      args: [],
    );
  }

  /// `입력하신 메일 주소로\n인증코드가 발송 되었습니다.`
  String get verification_code_sent {
    return Intl.message(
      '입력하신 메일 주소로\n인증코드가 발송 되었습니다.',
      name: 'verification_code_sent',
      desc: '',
      args: [],
    );
  }

  /// `인증코드가 재전송 되었습니다.`
  String get verification_code_sent_again {
    return Intl.message(
      '인증코드가 재전송 되었습니다.',
      name: 'verification_code_sent_again',
      desc: '',
      args: [],
    );
  }

  /// `인증 완료`
  String get verification_completed {
    return Intl.message(
      '인증 완료',
      name: 'verification_completed',
      desc: '',
      args: [],
    );
  }

  /// `이전 계좌의 잔액을 새로운 계좌로 최대한  빨리 이체를 진행하겠습니다. \n이체가 완료되면 앱 푸시 알림으로 알려 드리겠습니다.\n이용에 불편을 드려 죄송합니다.`
  String get verification_completed_desc {
    return Intl.message(
      '이전 계좌의 잔액을 새로운 계좌로 최대한  빨리 이체를 진행하겠습니다. \n이체가 완료되면 앱 푸시 알림으로 알려 드리겠습니다.\n이용에 불편을 드려 죄송합니다.',
      name: 'verification_completed_desc',
      desc: '',
      args: [],
    );
  }

  /// `본인인증에 필요한\n정보를 입력해주세요.`
  String get verification_detail_title {
    return Intl.message(
      '본인인증에 필요한\n정보를 입력해주세요.',
      name: 'verification_detail_title',
      desc: '본인인증 이름 입력 페이지 제목',
      args: [],
    );
  }

  /// `인증번호가 만료 되었습니다. 다시 시도해 주세요.`
  String get verification_expired {
    return Intl.message(
      '인증번호가 만료 되었습니다. 다시 시도해 주세요.',
      name: 'verification_expired',
      desc: '',
      args: [],
    );
  }

  /// `비밀번호 확인 후 지갑 이용을 하실 수 있으니 사용자 여러분의 이해 부탁드립니다.`
  String get verification_needed_before_use {
    return Intl.message(
      '비밀번호 확인 후 지갑 이용을 하실 수 있으니 사용자 여러분의 이해 부탁드립니다.',
      name: 'verification_needed_before_use',
      desc: '',
      args: [],
    );
  }

  /// `안전한 지갑 서비스 사용을 위해\n이체 비밀번호\n를 확인합니다.`
  String get verification_needed_title {
    return Intl.message(
      '안전한 지갑 서비스 사용을 위해\n이체 비밀번호\n를 확인합니다.',
      name: 'verification_needed_title',
      desc: '',
      args: [],
    );
  }

  /// `본인인증에 필요합니다.`
  String get verification_terms_title {
    return Intl.message(
      '본인인증에 필요합니다.',
      name: 'verification_terms_title',
      desc: '본인인증 약관창 제목',
      args: [],
    );
  }

  /// `버전정보`
  String get version_info {
    return Intl.message(
      '버전정보',
      name: 'version_info',
      desc: '',
      args: [],
    );
  }

  /// `잠시만 기다려 주세요!`
  String get wait_a_moment {
    return Intl.message(
      '잠시만 기다려 주세요!',
      name: 'wait_a_moment',
      desc: '',
      args: [],
    );
  }

  /// `지갑 주소`
  String get wallet_address {
    return Intl.message(
      '지갑 주소',
      name: 'wallet_address',
      desc: '',
      args: [],
    );
  }

  /// `지갑 개설이 완료되었습니다.`
  String get wallet_created {
    return Intl.message(
      '지갑 개설이 완료되었습니다.',
      name: 'wallet_created',
      desc: '',
      args: [],
    );
  }

  /// `가지고 계신 코인을\n모두 소진한 후 탈퇴가 가능합니다.`
  String get wallet_need_to_be_empty {
    return Intl.message(
      '가지고 계신 코인을\n모두 소진한 후 탈퇴가 가능합니다.',
      name: 'wallet_need_to_be_empty',
      desc: '',
      args: [],
    );
  }

  /// `스타이카 월렛은 회원님의 비밀번호를\n저장하지 않기 때문에 비밀번호 찾기 또한\n불가능 합니다. 설정하신 비밀번호는\n반드시 안전하게 보관해 주시길 바랍니다.`
  String get wallet_no_save_password {
    return Intl.message(
      '스타이카 월렛은 회원님의 비밀번호를\n저장하지 않기 때문에 비밀번호 찾기 또한\n불가능 합니다. 설정하신 비밀번호는\n반드시 안전하게 보관해 주시길 바랍니다.',
      name: 'wallet_no_save_password',
      desc: '',
      args: [],
    );
  }

  /// `로그아웃 하시겠습니까?`
  String get want_to_logout {
    return Intl.message(
      '로그아웃 하시겠습니까?',
      name: 'want_to_logout',
      desc: '',
      args: [],
    );
  }

  /// `환영합니다!\n스타이카입니다. `
  String get welcome_to_staika {
    return Intl.message(
      '환영합니다!\n스타이카입니다. ',
      name: 'welcome_to_staika',
      desc: '',
      args: [],
    );
  }

  /// `다른 기기에 로그인되어 있습니다. 해당 기기의 로그인을 해제 후 로그인 하시겠습니까?`
  String get wish_to_logout_from_other_device_and_login {
    return Intl.message(
      '다른 기기에 로그인되어 있습니다. 해당 기기의 로그인을 해제 후 로그인 하시겠습니까?',
      name: 'wish_to_logout_from_other_device_and_login',
      desc: '',
      args: [],
    );
  }

  /// `탈퇴하기`
  String get withdraw {
    return Intl.message(
      '탈퇴하기',
      name: 'withdraw',
      desc: '',
      args: [],
    );
  }

  /// `회원 탈퇴 완료`
  String get withdrawal_completed {
    return Intl.message(
      '회원 탈퇴 완료',
      name: 'withdrawal_completed',
      desc: '',
      args: [],
    );
  }

  /// `탈퇴한 회원의 이메일 주소로는 신규 가입이 불가합니다. 다른 이메일 주소를 사용해 주세요.`
  String get withdrawn_account {
    return Intl.message(
      '탈퇴한 회원의 이메일 주소로는 신규 가입이 불가합니다. 다른 이메일 주소를 사용해 주세요.',
      name: 'withdrawn_account',
      desc: '',
      args: [],
    );
  }

  /// `네`
  String get yes {
    return Intl.message(
      '네',
      name: 'yes',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<Lang> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'ko', countryCode: 'KR'),
      Locale.fromSubtags(languageCode: 'en', countryCode: 'US'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<Lang> load(Locale locale) => Lang.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
