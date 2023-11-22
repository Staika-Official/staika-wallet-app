import 'package:encrypt/encrypt.dart';
import 'package:logger/logger.dart';
import 'package:solana_web3/solana_web3.dart';

String encrypt(String secretKey, String email, String password) {
  String base64 = Key.fromUtf8(password + email).base64;

  Map<String, String> map = _getAlgorithm(base64);

  Key key = Key.fromUtf8(map['key']!);
  IV iv = IV.fromUtf8(map['iv']!);

  Encrypted encrypted = Encrypter(AES(key)).encrypt(secretKey, iv: iv);
  return encrypted.base64;
}

String? decrypt(String encryptedKey, String email, String password) {
  String base64 = Key.fromUtf8(password + email).base64;

  Map<String, String> map = _getAlgorithm(base64);

  Key key = Key.fromUtf8(map['key']!);
  IV iv = IV.fromUtf8(map['iv']!);

  Encrypted encrypted = Encrypted.fromBase64(encryptedKey);
  try {
    String decrypt = Encrypter(AES(key)).decrypt(encrypted, iv: iv);
    return decrypt;
  } catch (e) {
    Logger().d(e);
    return e.toString();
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

  print('keyStr: $keyStr');
  print('ivStr: $ivStr');

  return {'key': keyStr, 'iv': ivStr};
}

void main() {
  final wallet = Keypair.generateSync();
  Logger _logger = Logger();

  String email = 'iwpark@eztechfin.co.kr';
  String testEmail = '82mt6rd86r@privaterelay.appleid.com';
  String walletPassword = 'Eztechfin!@34';
  String testWalletPassword = 'RES3\$@#\$!@34';

  List<Map> list = [
    {
      'email': 'pihyohan@gmail.com',
      'key': 'zoNfbDsECwcRhYaLrJe7r1lHZP2aJ/o+ba/1fNxghEnuC1gKC2P0aKp4HI1soSMfl1sVisheQXJiYi54fj+08mh8Bl7Br/nxNaJb9n6t0HFbC7+Y+ss3tqwVstGMcJCt',
      'password': 'Park87016@',
    },
    {
      'email': 'pihyohan@gmail.com',
      'key': '7Ncl73+dF+yhcDDQsLzgV+UMtYxgCCOraulk4r0ozVtvVZtmuE3rCaX54r3Ywt9rxQLKhiOiANWG4vT0nHlSqUbFvz7pzk4B3qyfvgOvVEwDMC5JIFLdAn9qWzeuEoxn',
      'password': 'Park87016@',
    },
    {
      'email': 'pihyohan@gmail.com',
      'key': 'yZJcYGBFABAspPT1qrebhF1nRdu5cPRiGtXxNNxzi1/2HH4GZFrOfI9pRO9AiCxer2UZ0L57RnNIdktufC6e3z1tc2blkcX+E7RAyUKa8QphErO53+913KwVstGMcJCt',
      'password': 'Park87016@',
    },
    {
      'email': 'pihyohan@gmail.com',
      'key': 'zplufmdCYDJEtrXM1s2itHJQbs+NX+kUSY7UMLIH/2fXPDoJY0nUH4x4eKVqmzkf9nYL3oJgcQ1CZ059EnyV3FhzdmXxtNWnJ7tz6kCvpwBWCfGL3OtisawVstGMcJCt',
      'password': 'Park87016@',
    },
    {
      'email': 'pihyohancrypto@gmail.com',
      'key': 'Mz2AAyzjvzh84a/BGhzViRdORYlddqMfunpVHrs2i6kc0wTksgOBEtFpxrDyO9r5aUkbEwmBVYYW8iF/mLJgPr90KXqQW0vsAV/SiB3Wl7GfrudzU1ri3EdNW98Kdlw+',
      'password': 'Park87016@',
    },
    {
      'email': 'iwpark@eztechfin.co.kr',
      'key': 'ZI6riIDwCwO+G7Dgsc/+Uh2jkezflhMiETdM9/YsJ4RgVZmKWvBBCMuttzBcNQt4tkW9jB9vGABwQi22E+Mxl+MC8jLNeHJogKTqoI0o9aC9mG3laQIav8hj/Kpau1T1',
      'password': 'Eztechfin!@34',
    },
  ];

  for (Map item in list) {
    String? decryptedSecretKey = decrypt(item['key'], item['email'], item['password']);
    _logger.i(
      '\ndecryptSecretKey: $decryptedSecretKey',
    );
  }

  // 암호화된 시크릿키
  String encryptedSecretKey = encrypt(base58.encode(wallet.secretKey), testEmail, testWalletPassword);
  String? decryptedSecretKey = decrypt(encryptedSecretKey, testEmail, testWalletPassword);
  _logger.i(
    'pub key: ${wallet.publicKey.toBase58()}'
    '\nsecret key: ${base58.encode(wallet.secretKey)}'
    '\nencryptSecretKey: $encryptedSecretKey'
    '\ndecryptSecretKey: $decryptedSecretKey',
  );
}
