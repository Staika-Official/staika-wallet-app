
abstract class LoginRepository {
  Future<void> sendToken(String token, String provider);
}