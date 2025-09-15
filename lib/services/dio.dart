

import 'package:dio/dio.dart';

class Connection {

  static const String baseUrl = "https://fcm.googleapis.com/";




  Dio dio = Dio();

  Connection() {
    dio
      ..options.baseUrl = baseUrl
      ..options.connectTimeout = 30000
      ..options.receiveTimeout = 30000
      ..httpClientAdapter
      ..options.headers = {
        'Content-Type': 'application/json; charset=UTF-8',
        'accept': 'application/json',
        'Authorization':'key=AAAAMxz7SA0:APA91bFD4TQb6-kl6CraYc7trA9RGvcK6lSvziVgn-G6ek8Hj7QMdvHnDNITpbcw25_yM2a5Sup5igcrq0uxEfO9zx9Zc-421zWIVdx0uKeJsK6iXSp_MGtgVKZBevWS_IH8HbTDX5Lg'
      };
  }


  void send(String title,String message,String id) async {


    Map<String,dynamic> data = {
      "title":title,
      "body":message,
    };
    Map<String,dynamic> notification = {
      "to":"/topics/$id",
      "data":data
    };


    Response response = await dio.post("fcm/send", data: notification,);
    print(response.data.toString());

  }
}