import 'package:flutter/material.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/02
/// Time: 6:48 오후
 class WalletHistoryDetailView extends StatelessWidget {
   const WalletHistoryDetailView({Key? key}) : super(key: key);

   @override
   Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(),
     body: SingleChildScrollView(
      child: Container(
       margin: EdgeInsets.all(10),
       child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Container(
          padding: EdgeInsets.all(3),
          decoration: BoxDecoration(
           border: Border.all(
            color: Colors.black45,
           ),
          ),
          child: Text(
           '거래 상태 ',
           textAlign: TextAlign.center,
          ),
         ),
         Text(
          '출금 실패',
          textScaleFactor: 2,
         ),
         Text(
          '*받을 주소를 다시 확인해주세요.',
          style: TextStyle(color: Colors.deepOrange),
         ),
         Divider(),
         Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
           Text('거래시간'),
           Text('2018.12.20'),
          ],
         )
        ],
       ),
      ),
     ),
    );
   }
 }
