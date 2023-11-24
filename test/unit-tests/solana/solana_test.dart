import 'package:encrypt/encrypt.dart';
import 'package:logger/logger.dart';
import 'package:solana_web3/solana_web3.dart';

String encrypt(String secretKey, String email, String password) {
  String base64 = Key.fromUtf8(password + email).base64;

  Map<String, String> map = _getAlgorithm(base64);

  Key key = Key.fromUtf8(map['key']!);
  IV iv = IV.fromUtf8(map['iv']!);

  Encrypted encrypted = Encrypter(AES(key, mode: AESMode.ctr, padding: "PKCS7")).encrypt(secretKey, iv: iv);
  return encrypted.base64;
}

String? decrypt(String encryptedKey, String email, String password) {
  String base64 = Key.fromUtf8(password + email).base64;

  Map<String, String> map = _getAlgorithm(base64);

  Key key = Key.fromUtf8(map['key']!);
  IV iv = IV.fromUtf8(map['iv']!);

  Encrypted encrypted = Encrypted.fromBase64(encryptedKey);
  try {
    String decrypt = Encrypter(AES(key, mode: AESMode.ctr, padding: "PKCS7")).decrypt(encrypted, iv: iv);
    return decrypt;
  } catch (e) {
    Logger().d(e);
    return '';
  }
}

Map<String, String> _getAlgorithm(String base64) {
  late String keyStr;
  late String ivStr;

  if (base64.length < 32) {
    StringBuffer sb = StringBuffer();
    bool isPassword = true;
    while (true) {
      sb.write(base64);
      if (sb.length > 32) {
        keyStr = sb.toString().substring(0, 32);
        break;
      }
      isPassword = !isPassword;
    }
  } else {
    keyStr = base64.substring(0, 32);
  }
  ivStr = base64.substring(base64.length - 16, base64.length);

  return {'key': keyStr, 'iv': ivStr};
}

void main() {
  final wallet = Keypair.generateSync();
  Logger _logger = Logger();

  String email = 'iwpark@eztechfin.co.kr';
  String walletPassword = 'Eztechfin!@34';
  String testEmail = '82mt6rd86r@privaterelay.appleid.com';
  // 82mt6rd86r@privaterelay.appleid.com wfNI5FyPy45L4e++c8KHxMV+fLAVB+2Id1a+MsGgZz0K3DGED1m6+5OzL1ffyo1DHWBWpsUdxQqAhdIIwHRYZyzXfl8+rWbzqxNUyai1BzVw1trWz/7RaRSWyruHdQ9i
  // zicnet004@gmail.com LTYYb5Fl7tzSW+8td1FUDdd2VVhD6ZuSY8N1YEWQcRL/e/Kq+zL2Fs9uZ4LEAqsF2pa+RyCXB6GJRpoDHnzhoxrwg9IaUS7AQ2MHAz1p4mrUY0dbd67RaRx9kCMyj8KE
  String testWalletPassword = 'Park12!@#\$%&*';

  // 암호화된 시크릿키
  String encryptedSecretKey = encrypt(base58.encode(wallet.secretKey), testEmail, testWalletPassword);
  String? decryptedSecretKey =
      decrypt('wfNI5FyPy45L4e++c8KHxMV+fLAVB+2Id1a+MsGgZz0K3DGED1m6+5OzL1ffyo1DHWBWpsUdxQqAhdIIwHRYZyzXfl8+rWbzqxNUyai1BzVw1trWz/7RaRSWyruHdQ9i', testEmail, testWalletPassword);
  _logger.i(
    'pub key: ${wallet.publicKey.toBase58()}'
    '\nsecret key: ${base58.encode(wallet.secretKey)}'
    '\nencryptSecretKey: $encryptedSecretKey'
    '\ndecryptSecretKey: $decryptedSecretKey',
  );
}
