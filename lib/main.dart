import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:nurseapp/core/local/cache_helper.dart';

import 'features/login/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'features/socail/Layout/screens/home-user.dart';
import 'features/socail/Layout/socail_home_page.dart';

String uId = '';
String emailSave = '';
String getToken = '';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Handling a background message: ${message.messageId}");
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  await Firebase.initializeApp();

  ///todo Notification
  FirebaseMessaging.onMessage.listen((event) {
    print(event.data.toString());
  });


  FirebaseMessaging.onMessageOpenedApp.listen((event) {
    print(event.data.toString());
  });

  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  var deviceToken = await FirebaseMessaging.instance.getToken().then((value) {
    getToken = value!;
  });

  FirebaseMessaging.instance.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

  FirebaseMessaging.instance.setForegroundNotificationPresentationOptions();


  Widget widget = Column();

  uId = await CacheHelper.getData(key: 'uId') ?? '';
  emailSave = await CacheHelper.getData(key: 'emailSave') ?? '';
  print(uId);
  print(getToken);
  print(emailSave);

  if (uId.isEmpty) {
    widget = LoginScreen();
  } else {
    if (role == emailSave) {
      widget = const SocialHomePage();
    } else {
      widget = const HomeUser();
    }
  }
  runApp(MyApp(
    startWidget: widget,
  ));
}

class MyApp extends StatelessWidget {
  MyApp({super.key, required this.startWidget});

  // This widget is the root of your application.
  Widget startWidget;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        // useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: startWidget,
    );
  }
}
