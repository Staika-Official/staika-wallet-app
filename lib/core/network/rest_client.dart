import 'dart:io';

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:staika_app/data/models/estimated_fee_info_model.dart';
import 'package:staika_app/data/models/member_update_model.dart';
import 'package:staika_app/data/models/nft_detail_model.dart';
import 'package:staika_app/data/models/nft_model.dart';
import 'package:staika_app/data/models/patch_favorite_model.dart';
import 'package:staika_app/data/models/platform_users_model.dart';
import 'package:staika_app/data/models/price_info_model.dart';
import 'package:staika_app/data/models/send_favorite_model.dart';
import 'package:staika_app/data/models/sign_in_social_model.dart';
import 'package:staika_app/data/models/sign_out_social_model.dart';
import 'package:staika_app/data/models/sign_up_verify_email_model.dart';
import 'package:staika_app/data/models/terms_history_item_model.dart';
import 'package:staika_app/data/models/terms_history_model.dart';
import 'package:staika_app/data/models/test_wallet_create_model.dart';
import 'package:staika_app/data/models/test_wallet_info_model.dart';
import 'package:staika_app/data/models/token_info_model.dart';
import 'package:staika_app/data/models/transaction_info_model.dart';
import 'package:staika_app/data/models/verification_sms_model.dart';
import 'package:staika_app/data/models/verification_user_model.dart';
import 'package:staika_app/data/models/wallet_key_pair_model.dart';
import 'package:staika_app/data/models/wallet_member_model.dart';
import 'package:staika_app/data/models/wallet_nft_transactions_list_model.dart';
import 'package:staika_app/data/models/wallet_nft_transfer_model.dart';
import 'package:staika_app/data/models/wallet_nft_transfer_response_model.dart';
import 'package:staika_app/data/models/wallet_solana_transfer_model.dart';
import 'package:staika_app/data/models/wallet_solana_transfer_response_model.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/entity/identity_entity.dart';
import 'package:staika_app/domain/entity/lock_wallet_info_entity.dart';
import 'package:staika_app/domain/entity/member_user_entity.dart';
import 'package:staika_app/domain/entity/sign_up_verify_email_entity.dart';
import 'package:staika_app/domain/entity/terms_history_entity.dart';
import 'package:staika_app/domain/entity/token_entity.dart';
import 'package:staika_app/domain/entity/uaa_user_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';

part 'rest_client.g.dart';

@RestApi(baseUrl: "https://picsum.photos/")
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

  //v2 잔액 조회
  @GET("/api/on-chains/{platform}/users/{userId}/balances")
  Future<List<TokenInfoModel>> getTokenList(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String userId);

  //v2 잔액 조회 (단건)
  @GET("/api/on-chains/{platform}/tokens/{symbol}/users/{userId}/balances")
  Future<TokenInfoModel> getTokenBalance(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String symbol, @Path() String userId);

  //v2 지갑생성
  @POST("/api/on-chains/{platform}/wallets/users/{userId}?clientId=WALLET")
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json; charset=utf-8',
  })
  Future<WalletEntity> createWallet(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String userId, @Body() WalletKeyPairModel keyPair);

  //v2 지갑조회
  @GET("/api/on-chains/{platform}/wallets/users/{userId}")
  Future<WalletEntity> getWallet(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String userId);

  //지갑주소 검색
  @GET("/api/on-chains/{platform}/wallets/address")
  Future<WalletEntity> getAddress(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Query('userId') String userId);

  //지갑 비활성화
  @PATCH("/api/on-chains/{platform}/wallets/users/{userId}/disable")
  Future<void> disableWallet(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String userId);

  //지갑 인증
  @PATCH("/api/on-chains/{platform}/wallets/users/{userId}/verify")
  Future<void> verifyWallet(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String userId);

  //테스트 지갑생성
  @POST("/api/decrypt-test")
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json; charset=utf-8',
  })
  Future<void> createTestWallet(@CancelRequest() CancelToken cancelToken, @Body() TestWalletCreateModel testWalletCreateModel);

  //테스트 지갑조회
  @GET("/api/decrypt-test")
  Future<List<TestWalletInfoModel>> getTestWallets(@CancelRequest() CancelToken cancelToken, @Query('email') String email);

  //테스트 지갑 생성한 이메일 조회
  @GET("/api/decrypt-test/email")
  Future<dynamic> getTestEmails(@CancelRequest() CancelToken cancelToken);

  //v2 시세 조회
  @GET("/api/on-chains/quotes/markets/{market}/{platform}")
  Future<List<PriceInfoModel>> getPriceInfoList(@CancelRequest() CancelToken cancelToken, @Path() String market, @Path() String platform);

  // v2 시세 조회(단건)
  @GET("/api/on-chains/quotes/markets/{market}/{platform}/tokens/{symbol}")
  Future<PriceInfoModel> getPriceInfoBySymbol(@CancelRequest() CancelToken cancelToken, @Path() String market, @Path() String platform, @Path() String symbol);

  // v2 거래내역 조회
  @GET("/api/on-chains/v2/{platform}/tokens/{symbol}/users/{userId}/transactions")
  Future<List<TransactionInfoModel>> getTransactionHistory(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String symbol, @Path() String userId,
      @Query('clientId') String clientId, @Query('page') int page, @Query('size') int size);

  // v2 회원 검색
  @GET("/api/user-infos/users")
  Future<List<PlatformUsersModel>> searchNickname(@CancelRequest() CancelToken cancelToken, @Query('nickname') String nickname);

  // v2 회원 검색
  @GET("/api/on-chains/{platform}/wallets")
  Future<List<WalletMemberModel>> searchMemberByNickname(
      @CancelRequest() CancelToken cancelToken, @Path() String platform, @Query('nickname') String nickname, @Query('page') int page, @Query('size') int size);

  ///최근전송 회원 검색
  @GET("/api/on-chains/{platform}/wallets/users/{userId}/recent")
  Future<List<WalletMemberModel>> getRecentUser(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String userId, @Query('page') int page, @Query('size') int size);

  ///v2 즐겨찾기 회원 검색
  @GET("/api/favorites/user/{userId}")
  Future<List<WalletMemberModel>> getFavorites(@CancelRequest() CancelToken cancelToken, @Path() String userId);

  //v2 송금
  @POST("/api/on-chains/{platform}/tokens/{symbol}/users/{userId}/transfer")
  Future<WalletSolanaTransferResponseModel> requestTransfer(
      @CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String symbol, @Path() String userId, @Body() WalletSolanaTransferModel transferModel);

  // v2 수수료 조회
  @GET("/api/on-chains/{platform}/tokens/{symbol}/estimated-fee")
  Future<EstimatedFeeInfoModel> getEstimatedFee(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String symbol, @Query('destination') String destination);

  /// v2 즐겨찾기 추가
  @POST("/api/favorites/user/{userId}")
  Future<WalletMemberModel> postFavorite(@CancelRequest() CancelToken cancelToken, @Path() String userId, @Body() SendFavoriteModel favorite);

  /// v2 즐겨찾기 삭제
  @DELETE("/api/favorites/user/{userId}/{id}")
  Future<void> deleteFavorite(@CancelRequest() CancelToken cancelToken, @Path() String userId, @Path() int id);

  // v2 즐겨찾기 수정
  @PATCH("/api/favorites/user/{userId}")
  Future<WalletMemberModel> patchFavorite(@CancelRequest() CancelToken cancelToken, @Path() String userId, @Path() int id, @Body() PatchFavoriteModel favorite);

  ///소셜 로그인
  @POST("/api/sign-in/social")
  Future<TokenEntity> postToken(@CancelRequest() CancelToken cancelToken, @Body() SignInSocialModel signInSocialModel);

  ///accessToken 만료
  @POST("/api/sign-in/token")
  Future<TokenEntity> postRefreshToken(@CancelRequest() CancelToken cancelToken);

  ///로그아웃
  @DELETE("/api/sign-out")
  Future<void> deleteSignOut(@CancelRequest() CancelToken cancelToken, @Body() SignOutSocialModel signOutSocialModel);

  ///로그인후 id 얻기위한 uua account
  @GET("/api/account")
  Future<UserEntity> getUaaAccount(@CancelRequest() CancelToken cancelToken);

  /// 내정보 가저오기
  @GET("/api/users/{id}")
  Future<MemberUserEntity> getMemberInfo(@CancelRequest() CancelToken cancelToken, @Path() String id, @Query('clientId') String clientId);

  /// 회원정보 부분 수정
  @PATCH("/api/users/{id}")
  Future<MemberUserEntity> updateMemberInfo(@CancelRequest() CancelToken cancelToken, @Path() String id, @Body() MemberUpdateModel memberUpdateModel,
      {@Header('Content-Type') String contentType = 'application/merge-patch+json'});

  ///이미지 업로드
  @POST("/api/users/{id}/upload-profile-image")
  @MultiPart()
  Future<MemberUserEntity> postProfileImage(@CancelRequest() CancelToken cancelToken, @Path() String id, @Part() File profileImage);

  /// 1.4 회원 탈퇴
  @PUT("/api/account/users/{userId}/termination")
  Future<void> withdrawAccount(@CancelRequest() CancelToken cancelToken, @Path() String userId, @Body() Map<String, dynamic> model);

  /// 1.5 회원 탈퇴 철회
  @PUT("/api/account/users/{userId}/activation?clientId=WALLET")
  Future<void> activationAccount(@CancelRequest() CancelToken cancelToken, @Path() String userId);

  ///보드 로드
  @GET("/api/{client}/posts/list")
  Future<List<BoardPostsEntity>> getPostsList(@CancelRequest() CancelToken cancelToken, @Path() String client, @Query('boardTypes') String boardTypes, @Query('lang') String lang);

  ///보드 로드
  @GET("/api/{client}/posts/{id}")
  Future<BoardPostsEntity> getPostById(@CancelRequest() CancelToken cancelToken, @Path() String client, @Path() String id);

  /// 1.2 이용약관 히스토리 등록
  @POST("/api/terms-histories/users/{userId}")
  Future<TermsHistoryEntity> postTerms(@CancelRequest() CancelToken cancelToken, @Path() String userId, @Body() List<TermsHistoryModel> termsHistoryList);

  /// 1.3 이용약관 히스토리 조회
  @GET("/api/terms-histories/users/{userId}/WALLET")
  Future<List<TermsHistoryItemModel>> getTermsHistory(@CancelRequest() CancelToken cancelToken, @Path() String userId);

  /// 1.2.4 인증코드 메일 발송
  @POST("/api/sign-up/post-email")
  Future<SignUpVerifyEmailEntity> postEmail(@CancelRequest() CancelToken cancelToken, @Body() SignUpVerifyEmailModel signUpVerifyEmailModel);

  /// 1.2.5 인증코드 검증
  @POST("/api/sign-up/verify-email")
  Future<TokenEntity> verifyEmail(@CancelRequest() CancelToken cancelToken, @Body() SignUpVerifyEmailModel signUpVerifyEmailModel);

  /// 1.6.1 본인인증 - 인증코드 발송
  @POST("/api/user-identities/users/{userId}/sms")
  Future<IdentityEntity> sendMobile(@CancelRequest() CancelToken cancelToken, @Path() String userId, @Body() VerificationUserModel verificationUserModel);

  /// 1.6.2 본인인증 - 인증코드 검증
  @POST("/api/user-identities/users/{userId}/sms/verify")
  Future<IdentityEntity> verifyMobile(@CancelRequest() CancelToken cancelToken, @Path() String userId, @Body() VerificationSMSModel verificationSMSModel);

  ///회원의 락업된 지갑 조회
  @GET("/api/on-chains/solana/vesting/{walletAddress}")
  Future<List<LockWalletInfoEntity>> getLockWalletInfo(@CancelRequest() CancelToken cancelToken, @Path() String walletAddress);

  /// 솔라나 클라이언트 주소 조회
  @GET("/api/settings/codes/provider-url")
  Future<String> getProviderUrl(@CancelRequest() CancelToken cancelToken);

  /// 유저 NFT 목록 조회
  @GET("/api/on-chains/{platform}/users/{userId}/nfts")
  Future<List<NftModel>> getNftList(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String userId);

  /// 유저 NFT 단건 상세 조회
  @GET("/api/on-chains/{platform}/nfts/{mintAddress}")
  Future<NftDetailModel> getNftDetail(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String mintAddress);

  //NFT 전송
  @POST("/api/on-chains/{platform}/users/{userId}/nfts/transfer")
  Future<WalletNftTransferResponseModel> requestNftTransfer(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String userId, @Body() WalletNftTransferModel transferModel);

  /// 유저 NFT 거래내역 조회
  @GET("/api/on-chains/v2/{platform}/users/{userId}/nfts/transactions")
  Future<List<NftTransaction>> getNftTransactionsList(
      @CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String userId, @Query('clientId') String clientId, @Query('page') int page, @Query('size') int size);

  /// 유저 NFT 거래내역 조회
  @GET("/api/settings/timeout")
  Future<void> getTimeout(@CancelRequest() CancelToken cancelToken);
}
