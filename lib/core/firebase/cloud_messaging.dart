import 'package:firebase_messaging/firebase_messaging.dart';

//TODO. 개발자 계정 생성 후, iOS 클라이언트 셋업이 필요함.
Future<void> initFcm() async {
  final fcmToken = await FirebaseMessaging.instance.getToken();

  FirebaseMessaging.instance.onTokenRefresh.listen((fcmToken) {
    // TODO: 필요하면 토큰을 서버로 보내도록 한다.

    // Note: 이 콜백은 매번 앱이 실행되거나 새로운 토큰이 생성되었을 때 실행된다.
  }).onError((err) {
    // TODO: 에러 처리 (Crashlytics??)
  });

  await requestPermission();
  handleMessage();
}

void handleMessage() {
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    print('Got a message whilst in the foreground!');
    print('Message data: ${message.data}');

    if (message.notification != null) {
      print('Message also contained a notification: ${message.notification?.android}');
      print('Message also contained a notification: ${message.notification?.body}');
      print('Message also contained a notification: ${message.notification?.title}');
    }
  });
}

//for iOS and web
Future<void> requestPermission() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  NotificationSettings settings = await messaging.requestPermission();
}
