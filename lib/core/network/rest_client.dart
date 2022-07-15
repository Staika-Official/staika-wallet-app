import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import 'package:staika_app/data/models/event_list_model.dart';
import 'package:staika_app/data/models/send_favorite_model.dart';
import 'package:staika_app/data/models/send_transfer_model.dart';
import 'package:staika_app/data/models/sign_in_social_model.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/data/models/wallet_secretkey_model.dart';
import 'package:staika_app/domain/entity/favorites_entity.dart';
import 'package:staika_app/domain/entity/account_info_entity.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/entity/price_Info_entity.dart';
import 'package:staika_app/domain/entity/token_entity.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/entity/uaa_user_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/entity/wallet_member_search_entity.dart';

part 'rest_client.g.dart';

@RestApi(baseUrl: "https://picsum.photos/")
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

  @GET("/v2/list")
  Future<List<EventListModel>> getEventList(@CancelRequest() CancelToken cancelToken);

  ///회원의 Sol 와 SPL-Token 목록 조회
  @GET("/api/wallet/{wallet}/token")
  Future<List<AccountInfoEntity>> getWalletAccount(@CancelRequest() CancelToken cancelToken, @Path() String wallet);

  ///회원 Solana Wallet 생성
  @POST("/api/wallet")
  Future<WalletEntity> postWallet(@CancelRequest() CancelToken cancelToken);

  /// Wallet 생성후 시크릿키 암호화 후 전송
  @POST("/api/wallet/secretkey")
  Future<void> postSecretKey(@CancelRequest() CancelToken cancelToken, @Body() WalletSecretKeyModel secretKey);

  /// Wallet 생성후 시크릿키 암호화 후 전송
  @GET("/api/wallet/secretkey")
  Future<WalletSecretKeyModel> getSecretKey(@CancelRequest() CancelToken cancelToken);

  ///코인(토큰) 시세 조회
  @GET("/api/coin/solana/quotes")
  Future<List<PriceInfoEntity>> getPriceInfo(@CancelRequest() CancelToken cancelToken, @Query('mint') String mint);

  ///SPL-Token account 의 거래내역 조회
  @GET("/api/wallet/{wallet}/token/{account}/transaction")
  Future<List<TransactionEntity>> getTransaction(@CancelRequest() CancelToken cancelToken, @Path() String wallet, @Path() String account);

  ///회원 검색
  @GET("/api/destination/wallet")
  Future<List<WalletMemberEntity>> searchMember(@CancelRequest() CancelToken cancelToken, @Queries() Map<String, dynamic> model);

  ///최근전송 회원 검색
  @GET("/api/destination/recent")
  Future<List<WalletMemberEntity>> getRecentMember(@CancelRequest() CancelToken cancelToken);

  ///즐겨찾기 회원 검색
  @GET("/api/favorites")
  Future<List<WalletMemberEntity>> getFavorites(@CancelRequest() CancelToken cancelToken);

  @POST("/wallet/account/{publicKey}/transfer")
  Future<void> postTransfer(@CancelRequest() CancelToken cancelToken,@Path() String publicKey, @Body() SendTransferModel transferModel);

  @POST("/api/favorites")
  Future<WalletMemberEntity> postFavorite(@CancelRequest() CancelToken cancelToken, @Body() SendFavoriteModel favorite);

  @DELETE("/api/favorites/{id}")
  Future<void> deleteFavorite(@CancelRequest() CancelToken cancelToken, @Path() int id);

  @GET("/favorites")
  Future<FavoritesEntity> getFavoritesEntity();

  ///소셜 로그인
  @POST("/api/sign-in/social")
  Future<TokenEntity> postToken(@CancelRequest() CancelToken cancelToken, @Body() SignInSocialModel signInSocialModel);

  ///accessToken 만료
  @POST("/api/sign-in/token")
  Future<TokenEntity> postRefreshToken(@CancelRequest() CancelToken cancelToken);

  ///로그아웃
  @DELETE("/api/sign-out")
  Future<void> deleteSignOut(@CancelRequest() CancelToken cancelToken);

  ///로그인후 id 얻기위한 uua account
  @GET("/api/account")
  Future<UserEntity> getUaaAccount(@CancelRequest() CancelToken cancelToken);

  /// 내정보 가저오기                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               account
  @GET("/api/users/{id}")
  Future<MemberUserModel> getMemberInfo(@CancelRequest() CancelToken cancelToken, @Path() String id);

  ///보드 로드
  @GET("/api/posts/list")
  Future<List<BoardPostsEntity>> getPosts(@CancelRequest() CancelToken cancelToken, @Queries() Map<String, dynamic> model);
}
