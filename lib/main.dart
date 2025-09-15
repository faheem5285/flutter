
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:salesafe/Provider/Chat/chat_provider.dart';
import 'package:salesafe/screens/splash/splash_screen.dart';
import 'package:salesafe/services/my_notification.dart';



Future<dynamic> myBackgroundMessageHandler(RemoteMessage message) async {
  print(message.data);
  MyNotification.showNotification(message, flutterLocalNotificationsPlugin, message.notification == null);

  print("onBackground: ${message.notification?.title}/${message.notification?.body}/");
}
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(myBackgroundMessageHandler);

  MyNotification.initialize(flutterLocalNotificationsPlugin);
  runApp(const MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}



class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [

        ChangeNotifierProvider(create: (_) => ChatProvider()),

      ],
      child: GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Sale Safe',
          theme: ThemeData(
              colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue).copyWith(surface: const Color(0xffF9F9F9))
          ),
          home:const SplashScreen()
        // : const SchoolHome()
      ),
    );
  }
}

