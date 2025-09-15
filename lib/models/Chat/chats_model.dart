import 'package:cloud_firestore/cloud_firestore.dart';

class ChatsModel {
  String? receiverId;
  String? userId;
  String? lastMessage;
  String? lastMessageTime;
  EmployeeModel? employeeModel;

  ChatsModel(
      {this.employeeModel,
      this.lastMessage,
      this.lastMessageTime,
      this.userId,
      this.receiverId});

  factory ChatsModel.fromDocument(DocumentSnapshot doc) {
    return ChatsModel(
      employeeModel: EmployeeModel.fromJson(doc['employee']),
      lastMessage: doc['last_message'],
      lastMessageTime: doc['time'],
      receiverId: doc['receiver_id'],
      userId: doc['user_id'],
    );
  }
}

class EmployeeModel {
  String? id;
  String? image;
  String? name;
  String? email;
  String? number;
  String? location;

  EmployeeModel(
      {this.id, this.name, this.image, this.email, this.number, this.location});

  factory EmployeeModel.fromJson(Map<String, dynamic> json) {
    return EmployeeModel(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      email: json['email'],
      number: json['number'],
      location: json['location'],
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['image'] = image;
    data['email'] = email;
    data['number'] = number;
    data['location'] = location;
    return data;
  }
}
