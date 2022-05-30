import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:get/get.dart';

Future<void> initDynamicLink() async {
  //TODO. 개발자 계정 생성 후, iOS 클라이언트 셋업이 필요함.
  final PendingDynamicLinkData? initialLink = await FirebaseDynamicLinks.instance.getInitialLink();

  if (initialLink != null) {
    Get.toNamed(initialLink.link.path);
  }

  listenToDynamicLink();
}

void listenToDynamicLink() {
  FirebaseDynamicLinks.instance.onLink.listen((dynamicLinkData) {
    Get.toNamed(dynamicLinkData.link.path);
  }).onError((error) {
    // Handle errors
  });
}
