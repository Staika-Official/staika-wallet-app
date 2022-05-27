import 'package:firebase_analytics/firebase_analytics.dart';

void logEvent({required eventName, actionType, eventDesc}) async {
  await FirebaseAnalytics.instance.logEvent(
    name: eventName,
    parameters: {
      "action": actionType,
      "desc": eventDesc,
    },
  );
}
