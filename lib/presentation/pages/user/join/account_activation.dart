import 'package:flutter/material.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/user/join/account_activation_controller.dart';

class AccountActivation extends BaseViewWidget<AccountActivationController>{
  AccountActivation({Key? key}) : super(key: key, controller: AccountActivationController());

  @override
  bool setIsLeadingShow({bool isLeadingShow = true}) {
    return false;
  }

  @override
  Widget buildChildWidget(AccountActivationController? controller) {
    return Column(
      children: <Widget>[
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: <Widget>[
                  SizedBox(
                    width: 104,
                    height: 104,
                    child: Image.asset("assets/images/ic_activation.png"),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 18),
                    child: const Text(
                      '기존 회원정보로 계정이 복구됩니다.',
                      style: TextStyle(fontSize: 22, color: Colors.black),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 16),
                    child: const Text(
                      '탈퇴 후 14일 이내 로그인 시\n기존 회원정보 계정으로 복구됩니다.\n복구를 하시겠습니까?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Color.fromARGB(255, 165, 165, 165),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
            margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
            width: double.infinity,
            height: 60,
            child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      flex: 133,
                      child: MaterialButton(
                        height: 60,
                        elevation: 0,
                        color: const Color.fromARGB(255, 232, 232, 232),
                        disabledColor: const Color(0xffe8e8e8),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(13),
                          ),
                        ),
                        onPressed: () {
                          controller!.goLogin();
                        },
                        child: const Text(
                          '아니요',
                          style: TextStyle(
                            color: Color.fromARGB(255, 115, 115, 115),
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    const Spacer(
                      flex: 10,
                    ),
                    Expanded(
                      flex: 202,
                      child: MaterialButton(
                        height: 60,
                        elevation: 0,
                        color: Colors.black,
                        disabledColor: const Color(0xffe8e8e8),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(13),
                          ),
                        ),
                        onPressed: () {
                          controller!.activationAccount();
                        },
                        child: const Text(
                          '계정 복구 진행',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
        ),
      ],
    );
  }
}

