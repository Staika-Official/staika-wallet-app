import 'package:flutter/material.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/21
/// Time: 10:18 오전
class ErrorView {
  Widget defaultErrorBottomWidget(String message ,Function() confirm , Function() cancel){
    return Column(
      children: [
        Expanded(
          child: Container(
            color: Colors.white,
            width: double.infinity,
            height: double.infinity,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 35),
                    child:  Text(
                      message,
                      style: const TextStyle(color: Colors.black, fontSize: 26),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Container(
          color: Colors.white,
          height: 60,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: Row(
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 55),
                        primary: Colors.black,
                      ),
                      onPressed: cancel,
                      child: const Text(
                        '취소',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 20,),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 55),
                        primary: Colors.black,
                      ),
                      onPressed: confirm,
                      child: const Text(
                        '확인',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}