import 'dart:async';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:salesafe/models/Chat/chats_model.dart';
import 'package:salesafe/utills/constants.dart';
import '../../Models/Chat/message_model.dart';
import '../../Utills/showMessages.dart';


class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<String> inboxChatIds = [];

  String generateRandomId() {
    const String chars =
        'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final Random rnd = Random();
    return String.fromCharCodes(Iterable.generate(
        10, (_) => chars.codeUnitAt(rnd.nextInt(chars.length))));
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> getMessageList(
      {String? userId, String? receiverId}) {
    Future.delayed(Duration(seconds: 1));
    return _firestore
        .collection('Chat')
        .doc("${userId}_${receiverId}")
        .snapshots();
  }

  Future<void> clearCurrentUserMessages(
      {String? userId, String? receiverId}) async {
    DocumentReference<Map<String, dynamic>> docRef =
    _firestore.collection('Chat').doc('${userId}_${receiverId}');

    DocumentSnapshot<Map<String, dynamic>> doc = await docRef.get();

    if (doc.exists) {
      await docRef.delete();
      ShowMessage.toast("User Chat clear successfully");
    }
  }

  Future<bool> clearCurrentUserInbox(
      {String? userId, String? receiverId, BuildContext? context}) async {
    CollectionReference<Map<String, dynamic>> collectionRef =
    _firestore.collection('Chat');
    WriteBatch batch = FirebaseFirestore.instance.batch();

    inboxChatIds.forEach((element) {
      DocumentReference<Map<String, dynamic>> docRef =
      collectionRef.doc(element);
      batch.delete(docRef);
    });
    try {
      await batch.commit();
      ShowMessage.toast('Documents deleted successfully');
      return true;
    } catch (e) {
      print('Error deleting documents: $e');
      ShowMessage.toast("Error deleting chats");
      return false;
    }
  }

  StreamController<List<ChatsModel>> controller = StreamController();

  Future<List<ChatsModel>> getAllChats(String? userID) async {
    Future.delayed(Duration(seconds: 1));
    inboxChatIds = [];
    List<ChatsModel> chatModel = [];
    try {
      QuerySnapshot chatDocsSnapshot =
      await FirebaseFirestore.instance.collection('Chat').get();
      for (QueryDocumentSnapshot chatDoc in chatDocsSnapshot.docs) {
        String docId = chatDoc.id;
        List<String> userIds = docId.split('_');
        if (userIds[0] == userID) {
          chatModel.add(ChatsModel.fromDocument(chatDoc));
          inboxChatIds.add(chatDoc.id);
        }
      }
    } catch (error) {
      // Handle errors here
      print('Error fetching users chatted with: $error');
    }

    return chatModel;
  }

  Stream<List<ChatsModel>> convertFutureToStream(
      Future<List<ChatsModel>> future) async* {
    StreamController<List<ChatsModel>> controller = StreamController();
    List<ChatsModel> data = await future;
    controller.add(data);
    controller.close();
    yield* controller.stream;
  }

  createCurrentUserChat(
      MessageModel messageObj,
      String? userId,
      String? receiverId,
      String? receiverName,
      String? receiverImage,
      String? receiverEmail,
      String? receiverNumber,
      String? receiverLocation,
      ) async {
    EmployeeModel employeeModel = EmployeeModel(
        id: receiverId,
        name: receiverName,
        image: receiverImage,
        number: receiverNumber,
        email: receiverEmail,
        location: receiverLocation);

    DocumentSnapshot documentSnapshot = await _firestore
        .collection('Chat')
        .doc("${userId}_${receiverId}")
        .get();
    print('ChatService.createSecondUserChat 1:${userId}_${receiverId}');
    if (documentSnapshot.exists) {
      await _firestore
          .collection('Chat')
          .doc("${userId}_${receiverId}")
          .update({
        'employee': employeeModel.toJson(),
        'receiver_id': receiverId,
        'user_id': userId,
        'time': DateTime.now().toString(),
        'last_message':
        messageObj.type == 'text' ? messageObj.message : 'Media File',
        'messages': FieldValue.arrayUnion([messageObj.toJson()]),
      });
    } else {
      await _firestore.collection('Chat').doc("${userId}_${receiverId}").set({
        'messages': FieldValue.arrayUnion([messageObj.toJson()]),
        'employee': employeeModel.toJson(),
        'receiver_id': receiverId,
        'user_id': userId,
        'time': DateTime.now().toString(),
        'last_message':
        messageObj.type == 'text' ? messageObj.message : 'Media File',
      });
    }
  }

  createSecondUserChat(
      BuildContext context,
      MessageModel messageObj,
      String? userId,
      String? receiverId,
      ) async {
    DocumentSnapshot senderSnapshot = await _firestore
        .collection('users')
        .doc(firebaseAuth.currentUser!.uid)
        .get();
    String senderName = senderSnapshot.get('UserName') ?? '';
    String senderImage = senderSnapshot.get('imageLink') ?? '';
    String senderNumber = senderSnapshot.get('phoneNumber') ?? '';
    String senderEmail = senderSnapshot.get('Email') ?? '';
    String senderLocation = '';
    EmployeeModel employeeModel = EmployeeModel(
        id: userId,
        name: senderName?? '',
        image:senderImage ?? '',
        number: senderNumber??'',
        email:senderEmail ?? '',
        location:"",);
    DocumentSnapshot documentSnapshot = await _firestore
        .collection('Chat')
        .doc("${receiverId}_${userId}")
        .get();
    print('ChatService.createSecondUserChat 2:${receiverId}_${userId}');
    if (documentSnapshot.exists) {
      await _firestore
          .collection('Chat')
          .doc("${receiverId}_${userId}")
          .update({
        'employee': employeeModel.toJson(),
        'receiver_id': receiverId,
        'user_id': userId,
        'time': DateTime.now().toString(),
        'last_message':
        messageObj.type == 'text' ? messageObj.message : 'Media File',
        'messages': FieldValue.arrayUnion([messageObj.toJson()]),
      });
    } else {
      await _firestore.collection('Chat').doc("${receiverId}_${userId}").set({
        'messages': FieldValue.arrayUnion([messageObj.toJson()]),
        'employee': employeeModel.toJson(),
        'receiver_id': receiverId,
        'user_id': userId,
        'time': DateTime.now().toString(),
        'last_message':
        messageObj.type == 'text' ? messageObj.message : 'Media File',
      });
    }
  }

  void sendMessage({
    BuildContext? context,
    String? type,
    String? text,
    String? userId,
    String? receiverId,
    String? receiverName,
    String? receiverImage,
    String? receiverEmail,
    String? receiverNumber,
    String? receiverLocation,
  }) async {
    MessageModel messageObj = MessageModel(
      type: type,
      message: text,
      sender: userId,
      receiver: '',
      time: DateFormat('h:mm a').format(DateTime.now()),
      status: 'sent',
      id: generateRandomId(),
    );

    await createCurrentUserChat(
      messageObj,
      userId,
      receiverId,
      receiverName,
      receiverImage,
      receiverEmail,
      receiverNumber,
      receiverLocation,
    );

    await createSecondUserChat(
      context!,
      messageObj,
      userId,
      receiverId,
    );
  }


}
