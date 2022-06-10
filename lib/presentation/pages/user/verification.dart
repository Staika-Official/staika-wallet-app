import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Verification extends StatefulWidget {
  const Verification({Key? key}) : super(key: key);

  @override
  State<Verification> createState() => _VerificationState();
}

class _VerificationState extends State<Verification> {
  bool _checkAll = false;

  final List<Term> _termsList = [
    Term(title: "개인정보 이용동의", termCode: "01", isRequired: true),
    Term(title: "고유식별보호 처리 동의", termCode: "02", isRequired: true),
    Term(title: "통신사 이용약관 동의", termCode: "03", isRequired: true),
    Term(title: "서비스 이용약관", termCode: "04", isRequired: true),
  ];

  List<Widget> renderTermsList() {
    return _termsList
        .map(
          (term) => ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
            leading: GestureDetector(
              onTap: () => {agreeToTerm(term)},
              child: Container(
                width: 26,
                height: 26,
                padding: const EdgeInsets.all(6),
                child: Center(
                  child: SvgPicture.asset(
                    term.isChecked ? 'assets/images/icons/icon_check_theme.svg' : 'assets/images/icons/icon_check_grey.svg',
                  ),
                ),
              ),
            ),
            title: Text('[${term.isRequired ? '필수' : '선택'}] ${term.title}'),
            trailing: GestureDetector(
              onTap: () => {
                Get.toNamed(Routes.terms, arguments: {'termName': term.termCode})
              },
              child: SvgPicture.asset('assets/images/icons/icon_chevron_right_grey.svg'),
            ),
          ),
        )
        .toList();
  }

  void agreeToTerm(Term term) {
    setState(() {
      term.isChecked = !term.isChecked;
    });

    if (_termsList.every((term) => term.isChecked)) {
      setState(() {
        _checkAll = true;
      });
    } else {
      setState(() {
        _checkAll = false;
      });
    }
  }

  void checkAll() {
    if (_checkAll) {
      _termsList.forEach((term) {
        setState(() {
          term.isChecked = false;
        });
      });
    } else {
      _termsList.forEach((term) {
        setState(() {
          term.isChecked = true;
        });
      });
    }

    setState(() {
      _checkAll = !_checkAll;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Scaffold(
        appBar: AppBar(
          leading: GestureDetector(
            onTap: () => Get.back(),
            child: const SizedBox(
              width: 25,
              height: 25,
              child: Icon(
                Icons.arrow_back,
                size: 16,
                color: Color(0xff1f1f1f),
              ),
            ),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
        ),
        body: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 20,
                ),
                child: Text(
                  Lang.of(context).verification_terms_title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    height: 28 / 22,
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                      leading: GestureDetector(
                        onTap: () => {checkAll()},
                        child: Container(
                          width: 26,
                          height: 26,
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: _checkAll ? const Color(0xff7a7df5) : const Color(0xffE8E8EA),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              'assets/images/icons/icon_check_white.svg',
                            ),
                          ),
                        ),
                      ),
                      title: const Text('필수항목 모두 동의하기'),
                    ),
                    ...renderTermsList()
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                width: double.infinity,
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
                  onPressed: _checkAll ? () => {} : null,
                  child: Text(
                    '다음',
                    style: TextStyle(
                      color: _checkAll ? Colors.white : const Color(0xff737373),
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class Term {
  String title;
  String termCode;
  bool isRequired = false;
  bool isChecked = false;

  Term({required this.title, required this.termCode, this.isRequired = false});
}
