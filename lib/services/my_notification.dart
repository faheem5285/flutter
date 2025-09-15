
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'package:url_launcher/url_launcher.dart';

import '../main.dart';

class MyNotification {
  static Future<void> initialize(
      FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin) async {
    var androidInitialize =
    new AndroidInitializationSettings('logo');
    // var iOSInitialize = IOSInitializationSettings();
    var initializationsSettings =
    InitializationSettings(android: androidInitialize);
    flutterLocalNotificationsPlugin.initialize(initializationsSettings,
    );

    // onDidReceiveBackgroundNotificationResponse: (details) {
    //   print("Link1" + url.toString());
    //   if (url!.isNotEmpty) {
    //     try {
    //       launchUrl(Uri.parse(url!));
    //     } catch (e) {
    //       print(e.toString());
    //
    //     }
    //   }
    //   else{
    //     Dashboard.index = 1;
    //   }
    // }, onDidReceiveNotificationResponse: (details) {
    // print("Link1" + url.toString());
    // if (url!.isNotEmpty) {
    // try {
    // launchUrl(Uri.parse(url!));
    // } catch (e) {
    // print(e.toString());
    // }
    // }
    // else {
    // Dashboard.index = 1;
    //
    // }
    // }

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      // print(message.data);
      //
      // if(message.notification == null){
      //   showBigTextNotification(message.data['title'], message.data['body'], null, flutterLocalNotificationsPlugin);
      //   return;
      // }
      // print("onMessage: ${message.notification.title}/${message.notification.body}/${message.notification.titleLocKey}");
      showNotification(message, flutterLocalNotificationsPlugin,
          message.notification == null);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("App Oppened");
      String title, body, link;
      title = message.data['title'];
      body = message.data['body'];
      link = message.data['link'];
      launchUrl(Uri.parse(link));

      if (link.isNotEmpty) {
        try
        {
          launchUrl(Uri.parse(link));
        }
        catch(e){

        }
      } else {
        try {
        } catch (e) {}
      }
    });
  }

  static late String? url;

  static Future<void> showNotification(RemoteMessage message,
      FlutterLocalNotificationsPlugin fln, bool data) async {
    String _title;
    String _body;
    if (data) {
      _title = message.data['title'];
      _body = message.data['body'];


    } else {
      _title = message.notification!.title!;
      _body = message.notification!.body!;
    }
    showTextNotification(_title, _body, fln);
  }
}

Future<void> showTextNotification(
    String title, String body, FlutterLocalNotificationsPlugin fln) async {
  const AndroidNotificationDetails androidPlatformChannelSpecifics =
  AndroidNotificationDetails(
    'your channel id',
    'your channel name',
    playSound: true,
    importance: Importance.max,
    priority: Priority.max,
    sound: RawResourceAndroidNotificationSound('notification'),
  );
  const NotificationDetails platformChannelSpecifics =
  NotificationDetails(android: androidPlatformChannelSpecifics);
  await fln.show(
    DateTime.now().millisecond,

    title,
    body,
    platformChannelSpecifics,
  );
}

Future<dynamic> myBackgroundMessageHandler(RemoteMessage message) async {
  // print(message.data);
  MyNotification.showNotification(
      message, flutterLocalNotificationsPlugin, message.notification == null);

  //print("onBackground: ${message.notification.title}/${message.notification.body}/${message.notification.titleLocKey}");
}
