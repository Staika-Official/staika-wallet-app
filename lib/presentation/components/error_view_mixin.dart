import 'package:flutter/material.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/21
/// Time: 10:18 오전
class ErrorView {
  Widget defaultErrorBottomWidget(String message ,Function() confirm , Function() cancel){
    return Column(
      children: <Widget>[
        Expanded(
          child: Center(
            child: Text(
              message,
              style: const TextStyle(color: Colors.black, fontSize: 26),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: <Widget>[
              Expanded(
                flex: 133,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(0, 55),
                    primary: Colors.black,
                  ),
                  onPressed: confirm,
                  child: const Text('확인')
                ),
              ),
              const Spacer(
                flex: 10,
              ),
              Expanded(
                flex: 202,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(0, 55),
                    primary: const Color.fromARGB(255, 232, 232, 232),
                  ),
                  onPressed: cancel,
                  child: const Text('취소',
                    style: TextStyle(
                      color: Color.fromARGB(255, 115, 115, 115),
                    ),
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
  Widget singleErrorBottomWidget(String message ,Function() confirm){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          child: Center(
            child: Text(
              message,
              style: const TextStyle(color: Colors.black, fontSize: 26),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(0, 55),
                primary: Colors.black,
              ),
              onPressed: confirm,
              child: const Text('확인')
          ),
        )
      ],
    );
  }
}