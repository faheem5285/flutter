class MessageModel {
  String? message;
  String? sender;
  String? receiver;
  String? time;
  String? status;
  String? type;
  String? id;

  MessageModel({required this.message, required this.type,required this.sender, required this.receiver, required this.time, required this.status, required this.id});

  MessageModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    sender = json['sent_from'];
    receiver = json['sent_to']??'';
    time = json['sent_time'];
    status = json['status'];
    type = json['type'];
    id = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['message'] = message;
    data['sent_from'] = sender;
    data['sent_to'] = receiver;
    data['sent_time'] = time;
    data['type'] = type;
    data['status'] = status;
    data['uuid'] = id;
    return data;
  }
}
