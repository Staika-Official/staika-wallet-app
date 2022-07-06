import 'package:email_validator/email_validator.dart';
import 'package:staika_app/domain/use_cases/login_usecase.dart';

enum SocialType{
  KAKAO, GOOGLE, APPLE, TEST
}

extension SocialTypeName on SocialType{
  String get value{
    switch(this){
      case SocialType.KAKAO:
        return 'KAKAO';
      case SocialType.GOOGLE:
        return 'GOOGLE';
      case SocialType.APPLE:
        return 'APPLE';
      case SocialType.TEST:
        return 'TEST';
    }
  }
}