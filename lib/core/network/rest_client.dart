import 'dart:io';

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:staika_app/data/models/member_update_model.dart';
import 'package:staika_app/data/models/price_info_model.dart';
import 'package:staika_app/data/models/send_favorite_model.dart';
import 'package:staika_app/data/models/send_transfer_model.dart';
import 'package:staika_app/data/models/sign_in_social_model.dart';
import 'package:staika_app/data/models/sign_out_social_model.dart';
import 'package:staika_app/data/models/sign_up_verify_email_model.dart';
import 'package:staika_app/data/models/terms_history_model.dart';
import 'package:staika_app/data/models/token_info_model.dart';
import 'package:staika_app/data/models/transaction_info_model.dart';
import 'package:staika_app/data/models/transfer_request_body_model.dart';
import 'package:staika_app/data/models/verification_sms_model.dart';
import 'package:staika_app/data/models/verification_user_model.dart';
import 'package:staika_app/data/models/wallet_secretkey_model.dart';
import 'package:staika_app/domain/entity/account_info_entity.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/entity/identity_entity.dart';
import 'package:staika_app/domain/entity/member_user_entity.dart';
import 'package:staika_app/domain/entity/price_Info_entity.dart';
import 'package:staika_app/domain/entity/sign_up_verify_email_entity.dart';
import 'package:staika_app/domain/entity/terms_history_entity.dart';
import 'package:staika_app/domain/entity/token_entity.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/entity/uaa_user_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/entity/wallet_fee_entity.dart';
import 'package:staika_app/domain/entity/wallet_member_search_entity.dart';
import 'package:staika_app/domain/entity/wallet_transfer_entity.dart';

import '../../domain/entity/lock_wallet_info_entity.dart';

part 'rest_client.g.dart';

@RestApi(baseUrl: "https://picsum.photos/")
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

  ///회원의 Sol 와 SPL-Token 목록 조회
  @Deprecated('do not use')
  @GET("/api/wallet/{wallet}/token")
  //api/on-chains/{platform}/users/{userId}/balances
  Future<List<AccountInfoEntity>> getWalletAccount(@CancelRequest() CancelToken cancelToken, @Path() String wallet);

  //v2 잔액 조회
  @GET("/api/on-chains/{platform}/users/{userId}/balances")
  Future<List<TokenInfoModel>> getTokenList(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String userId);

  //v2 잔액 조회 (단건)
  @GET("/api/on-chains/{platform}/tokens/{symbol}/users/{userId}/balances")
  Future<TokenInfoModel> getTokenBalance(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String symbol, @Path() String userId);

  ///회원 Solana Wallet 생성
  @Deprecated('do not use')
  @POST("/api/wallet")
  //api/on-chains/{platform}/wallets/users/{userId}
  Future<WalletEntity> postWallet(@CancelRequest() CancelToken cancelToken);

  //v2 지갑생성
  @POST("/api/on-chains/{platform}/wallets/users/{userId}")
  Future<WalletEntity> createWallet(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String userId);

  /// Wallet 생성후 시크릿키 암호화 후 전송
  @Deprecated('do not use')
  @POST("/api/wallet/secretkey")
  Future<void> postSecretKey(@CancelRequest() CancelToken cancelToken, @Body() WalletSecretKeyModel secretKey);

  /// Wallet 생성후 시크릿키 암호화 후 전송
  @Deprecated('do not use')
  @GET("/api/wallet/secretkey")
  Future<WalletEntity> getSecretKey(@CancelRequest() CancelToken cancelToken);

  ///코인(토큰) 시세 조회
  @Deprecated('do not use')
  @GET("/api/coin/solana/quotes")
  //api/on-chains/quotes/markets/{market}/{platform}
  Future<List<PriceInfoEntity>> getPriceInfo(@CancelRequest() CancelToken cancelToken, @Query('mint') String mint);

  //v2 시세 조회
  @GET("/api/on-chains/quotes/markets/{market}/{platform}")
  Future<List<PriceInfoModel>> getPriceInfoList(@CancelRequest() CancelToken cancelToken, @Path() String market, @Path() String platform);

  // v2 시세 조회(단건)
  @GET("/api/on-chains/quotes/markets/{market}/{platform}/tokens/{symbol}")
  Future<PriceInfoModel> getPriceInfoBySymbol(@CancelRequest() CancelToken cancelToken, @Path() String market, @Path() String platform, @Path() String symbol);

  ///SPL-Token account 의 거래내역 조회
  @Deprecated('do not use')
  @GET("/api/wallet/{wallet}/token/{account}/transaction")
  // api/on-chains/{platform}/tokens/{symbol}/users/{userId}/transactions
  Future<List<TransactionEntity>> getTransaction(@CancelRequest() CancelToken cancelToken, @Path() String wallet, @Path() String account, @Queries() Map<String, dynamic> queries);

  // v2 거래내역 조회
  @GET("/api/on-chains/{platform}/tokens/{symbol}/users/{userId}/transactions")
  Future<List<TransactionInfoModel>> getTransactionHistory(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String symbol, @Path() String userId);

  ///회원 검색
  @GET("/api/destination/wallet") //TODO 수정 필요
  Future<List<WalletMemberEntity>> searchMember(@CancelRequest() CancelToken cancelToken, @Queries() Map<String, dynamic> model);

  ///최근전송 회원 검색
  @GET("/api/destination/recent") //TODO 수정 필요
  Future<List<WalletMemberEntity>> getRecentMember(@CancelRequest() CancelToken cancelToken);

  ///v2 즐겨찾기 회원 검색
  @GET("/api/favorites/user/{userId}")
  Future<List<WalletMemberEntity>> getFavorites(@CancelRequest() CancelToken cancelToken, @Path() String userId);

  ///송금
  @Deprecated('do not use')
  @POST("/api/wallet/{wallet}/token/{account}/transfer")
  //api/on-chains/{platform}/tokens/{symbol}/users/{userId}/transfer
  Future<WalletTransferEntity> postTransfer(@CancelRequest() CancelToken cancelToken, @Path() String wallet, @Path() String account, @Body() SendTransferModel transferModel);

  //v2 송금
  @POST("/api/on-chains/{platform}/tokens/{symbol}/users/{userId}/transfer")
  Future<void> requestTransfer(@CancelRequest() CancelToken cancelToken, String platform, @Path() String symbol, @Path() String userId, @Body() TransferRequestBodyModel transferModel);

  ///수수료 조회
  @POST("/api/wallet/{wallet}/token/{account}/transfer/estimated-fee")
  //api/on-chains/{platform}/tokens/{symbol}/estimated-fee
  Future<WalletFeeEntity> postFee(@CancelRequest() CancelToken cancelToken, @Path() String wallet, @Path() String account, @Body() SendTransferModel transferModel);

  // v2 수수료 조회
  @GET("/api/on-chains/{platform}/tokens/{symbol}/estimated-fee")
  Future<List<PriceInfoModel>> getEstimatedFee(@CancelRequest() CancelToken cancelToken, @Path() String platform, @Path() String symbol, @Query('destination') String destination);

  /// v2 즐겨찾기 추가
  @POST("/api/favorites/user/{userId}")
  Future<WalletMemberEntity> postFavorite(@CancelRequest() CancelToken cancelToken, @Path() String userId, @Body() SendFavoriteModel favorite);

  /// v2 즐겨찾기 삭제
  @DELETE("/api/favorites/user/{userId}/{id}")
  Future<void> deleteFavorite(@CancelRequest() CancelToken cancelToken, @Path() String userId, @Path() int id);

  // v2 즐겨찾기 수정
  @PATCH("/api/favorites/user/{userId}")
  Future<WalletMemberEntity> patchFavorite(@CancelRequest() CancelToken cancelToken, @Path() String userId, @Path() int id, @Body() SendFavoriteModel favorite);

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
  @PUT("/api/account/termination")
  Future<void> withdrawAccount(@CancelRequest() CancelToken cancelToken, @Body() Map<String, dynamic> model);

  /// 1.5 회원 탈퇴 철회
  @PUT("/api/account/activation")
  Future<void> activationAccount(@CancelRequest() CancelToken cancelToken);

  ///보드 로드
  @Deprecated('do not use') // TODO. 수정 필요
  @GET("/api/wallet/posts/list")
  // api/$platform/posts/list queryParameters: {'boardTypes': boardTypes, 'lang': 'ko'} (TERMS,PRIVACY,LOCATION,MARKETING)
  Future<List<BoardPostsEntity>> getPosts(@CancelRequest() CancelToken cancelToken, @Queries() Map<String, dynamic> model);

  @GET("/api/{client}/posts/list")
  Future<List<BoardPostsEntity>> getPostsList(@CancelRequest() CancelToken cancelToken, @Path() String client, @Query('boardTypes') String boardTypes, @Query('lang') String lang);

  ///보드 로드
  @Deprecated('do not use') // TODO. 수정 필요
  @GET("/api/wallet/posts/listOne")
  // api/$platform/posts/$id
  Future<List<BoardPostsEntity>> getFirstPosts(@CancelRequest() CancelToken cancelToken, @Queries() Map<String, dynamic> model);

  @GET("/api/{client}/posts/{id}")
  Future<BoardPostsEntity> getPostById(@CancelRequest() CancelToken cancelToken, @Path() String client, @Path() String id);

  /// 1.2 이용약관 히스토리 등록
  @POST("/api/terms-histories/users/{userId}")
  Future<TermsHistoryEntity> postTerms(@CancelRequest() CancelToken cancelToken, @Path() String userId, @Body() List<TermsHistoryModel> termsHistoryList);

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
}
