import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart' as foundation;
import 'package:permission_handler/permission_handler.dart';
import 'package:uuid/uuid.dart';
import 'package:firebase_storage/firebase_storage.dart'as firebase_storage;
import 'package:provider/provider.dart';
import 'package:salesafe/Provider/Chat/chat_provider.dart';
import 'package:salesafe/customWidgets/mytext.dart';
import 'package:salesafe/customWidgets/mytextfield.dart';
import 'package:salesafe/customWidgets/popupMenuButton.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:salesafe/screens/dashboard/Chat/Components/otherUserProfile.dart';
import 'package:salesafe/screens/dashboard/Chat/Components/record_audio.dart';
import 'package:salesafe/services/chat_service.dart';
import 'package:salesafe/services/location_manager.dart';
import 'package:salesafe/utills/constants.dart';
import 'package:salesafe/utills/showMessages.dart';
import 'package:voice_message_package/voice_message_package.dart';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';

import '../../../Models/Chat/message_model.dart';


class ChatScreen extends StatefulWidget {
  const ChatScreen({
    super.key,
    required this.receiverId,
    required this.receiverImage,
    required this.receiverName,
    required this.receiverEmail,
    required this.receiverNumber,
    required this.receiverLocation,
  });

  final String? receiverId;
  final String? receiverName;
  final String? receiverImage;
  final String? receiverEmail;
  final String? receiverNumber;
  final String? receiverLocation;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  bool emojiShowing = false;
  TextEditingController messageController = TextEditingController();
  ChatService chatService = ChatService();
  String? imageLink;

  _onBackspacePressed() {
    messageController
      ..text = messageController.text.characters.toString()
      ..selection = TextSelection.fromPosition(
          TextPosition(offset: messageController.text.length));
  }

  String? audioFilePath = '';


  Future<String?> uploadAudioToFirebaseStorage(String? audioFilePath) async {
    if (audioFilePath == null || audioFilePath.isEmpty) {
      return null;
    }

    // Create a reference to the location you want to upload to in Firebase Storage
    Reference storageReference = FirebaseStorage.instance.ref().child('audio').child('audio_file.mp3');

    // Upload the file to Firebase Storage
    UploadTask uploadTask = storageReference.putFile(File(audioFilePath));

    // Await the completion of the upload task
    TaskSnapshot taskSnapshot = await uploadTask;

    // Get the download URL for the uploaded file
    String? downloadUrl = await taskSnapshot.ref.getDownloadURL();

    return downloadUrl;
  }


  Widget emoji() {
    var appSize = MediaQuery.of(context).size;
    return Column(
      children: [
        SizedBox(
          height: 15,
        ),
        Row(
          children: [
            SizedBox(
              width: 11,
            ),
            InkWell(
                onTap: () async {
                  setState(() {
                    emojiShowing = !emojiShowing;
                  });
                  FocusScope.of(context).unfocus();
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    "assets/images/emoji.png",
                    height: Get.height * 0.025,
                  ),
                )),
            SizedBox(
              width: 7,
            ),
            GestureDetector(
                onTap: () async {
                  await fetchPermissions();
                  bool permissionsGranted =
                  await permissionManager.checkPermissions();
                  if (permissionsGranted) {
                    getProfileGallery();
                  } else {
                    ShowMessage.toast(
                        "Goto settings and add necessary permissions");
                  }
                },
                child: Icon(
                  Icons.add,
                  color: Resource.colors.themeColor,
                  size: 30,
                )
              // SvgPicture.asset(
              //   Resource.images.imageIcon,
              // ),
            ),
            audioFilePath!.isEmpty
                ? Expanded(
              child: Container(
                width: appSize.width * 0.6,
                child: SimpleTextField(
                    onTap: () {
                      setState(() {
                        emojiShowing = false;
                      });
                    },
                    keyboardType: TextInputType.text,
                    // onFieldSubmitted: _handleSubmitted,
                    textEditingController: messageController,
                    read: false,
                    hint: 'Type your Message',
                    formate: null),
              ),
            )
                : SizedBox(),
            audioFilePath!.isNotEmpty
                ? const Expanded(child: SizedBox())
                : SizedBox(),
            audioFilePath!.isEmpty
                ? InkWell(
              onTap: () async {
                if (messageController.text.isNotEmpty) {
                  String message = messageController.text.trim();
                  _handleSubmitted(message);
                }
              },
              child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.send,
                    color: Resource.colors.themeColor,
                    size: 30,
                  )),
            )
                : SizedBox(),
            const SizedBox(
              width: 10,
            ),
            RecordingScreen(
              onStart: () async {
                await fetchPermissions();
                bool permissionsGranted =
                await permissionManager.checkPermissions();
                if (!permissionsGranted) {
                  ShowMessage.toast(
                      "Goto settings and add necessary permissions");
                }
              },
              sendNow: (bool? value) async {
                if (value!) {
                  // Upload audio file to Firebase Storage
                  String? downloadUrl = await uploadAudioToFirebaseStorage(audioFilePath);

                  if (downloadUrl != null) {
                    // Send message with audio URL to Firebase Realtime Database or Firestore
                    chatService.sendMessage(
                      context: context,
                      type: 'audio',
                      text: downloadUrl, // Use the download URL as the text
                      userId: firebaseAuth.currentUser!.uid,
                      receiverId: widget.receiverId!,
                      receiverName: widget.receiverName,
                      receiverImage: widget.receiverImage,
                      receiverEmail: widget.receiverEmail,
                      receiverNumber: widget.receiverNumber,
                      receiverLocation: widget.receiverLocation,
                    );

                    setState(() {
                      audioFilePath = "";
                    });
                  } else {
                    print("Failed to upload audio to Firebase Storage");
                    // Handle failure to upload audio
                  }
                }
              },

              onDelete: (String? audioPath) {
                setState(() {
                  audioFilePath = "";
                });
              },
              onStop: (String? audioPath) async {
                setState(() {
                  audioFilePath = audioPath;
                });
              },
            ),
            const SizedBox(
              width: 10,
            ),
          ],
        ),
        Offstage(
          offstage: !emojiShowing,
          child: SizedBox(
              height: 250,
              child: EmojiPicker(
                textEditingController: messageController,
                onBackspacePressed: _onBackspacePressed,
                config: Config(
                  columns: 7,
                  emojiSizeMax: 32 *
                      (foundation.defaultTargetPlatform == TargetPlatform.iOS
                          ? 1.30
                          : 1.0),
                  verticalSpacing: 0,
                  horizontalSpacing: 0,
                  gridPadding: EdgeInsets.zero,
                  initCategory: Category.RECENT,
                  bgColor: const Color(0xFFF2F2F2),
                  indicatorColor: Colors.blue,
                  iconColor: Colors.grey,
                  iconColorSelected: Colors.blue,
                  backspaceColor: Colors.blue,
                  skinToneDialogBgColor: Colors.white,
                  skinToneIndicatorColor: Colors.grey,
                  enableSkinTones: true,
                  recentTabBehavior: RecentTabBehavior.RECENT,
                  recentsLimit: 28,
                  replaceEmojiOnLimitExceed: false,
                  noRecents: const Text(
                    'No Resents',
                    style: TextStyle(fontSize: 20, color: Colors.black26),
                    textAlign: TextAlign.center,
                  ),
                  loadingIndicator: const SizedBox.shrink(),
                  tabIndicatorAnimDuration: kTabScrollDuration,
                  categoryIcons: const CategoryIcons(),
                  buttonMode: ButtonMode.MATERIAL,
                  checkPlatformCompatibility: true,
                ),
              )),
        ),
      ],
    );
  }

  void _handleSubmitted(String text) {

    messageController.clear();
    chatService.sendMessage(
      context: context,
      type: 'text',
      text: text,
      userId: firebaseAuth.currentUser!.uid,
      receiverId: widget.receiverId,
      receiverImage: widget.receiverImage,
      receiverName: widget.receiverName,
      receiverEmail: widget.receiverEmail,
      receiverNumber: widget.receiverNumber,
      receiverLocation: widget.receiverLocation,
    );
  }

  final permissionManager = PermissionManager();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      // var profileService = ProfileService();
      // await profileService.getUserProfile(context);
    });
    fetchPermissions();
  }

  fetchPermissions() async {
    bool permissionsGranted = await permissionManager.checkPermissions();
    if (!permissionsGranted) {
      Map<Permission, PermissionStatus> permissionStatuses =
      await permissionManager.requestPermissions(context);

      permissionManager.checkAndHandlePermissions(permissionStatuses, context);
    }
  }

  @override
  Widget build(BuildContext context) {
    var appSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Resource.colors.whiteColor,
      body: SafeArea(
        child: Consumer<ChatProvider>(builder: (context, chatProvider, _) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 18.0),
                          child: GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Icon(
                                Icons.arrow_back,
                                color: Resource.colors.blackColor,
                                size: 27,
                              )),
                        ),
                        SizedBox(
                          width: 25,
                        ),
                        Container(
                            decoration: BoxDecoration(
                              color: Resource.colors.appprimarycolor,
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: Resource.colors.themeColor),
                            ),
                            child: (widget.receiverImage != null &&
                                widget.receiverImage != '')
                                ? Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: NetworkImage(
                                        widget.receiverImage!),
                                    fit: BoxFit.fill,
                                  )),
                            )
                                : Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: AssetImage(
                                        'assets/images/avatar.png'),
                                  ),
                                ))),
                        SizedBox(
                          width: 15,
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.to(OtherUserProfileScreen(
                              receiverNumber: widget.receiverNumber ?? '',
                              receiverLocation: widget.receiverLocation ?? '',
                              receiverEmail: widget.receiverEmail ?? '',
                              receiverImage: widget.receiverImage ?? '',
                              receiverName: widget.receiverName ?? '',
                              receiverId: widget.receiverId ?? '',
                            ));
                          },
                          child: MyText(
                            text: "${widget.receiverName}",
                            textcolor: Resource.colors.blackColor,
                            fontSize: appSize.width * 0.042,

                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: popUpMenuButton(() async {
                            await chatService.clearCurrentUserMessages(
                                userId: firebaseAuth.currentUser!.uid,
                                receiverId: widget.receiverId!);
                          }, "Clear Chat", Icons.clear_all),
                        )
                      ],
                    )
                  ],
                ),
              ),
              Expanded(
                child: StreamBuilder<DocumentSnapshot>(
                    stream: chatService.getMessageList(
                        userId:
                        firebaseAuth.currentUser!.uid,
                        receiverId: widget.receiverId!),
                    builder: (BuildContext context,
                        AsyncSnapshot<DocumentSnapshot> snapshot) {
                      if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}');
                      }

                      if (snapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const Center(
                            child: CupertinoActivityIndicator());
                      }
                      if (!snapshot.data!.exists) {
                        return Center(
                          child: MyText(
                            text: 'No message found',
                            textcolor: Resource.colors.blackColor,
                            fontSize: appSize.width * 0.032,
                            textAlign: TextAlign.left,
                          ),
                        );
                      }
                      if ((snapshot.data!.data() as Map).isEmpty) {
                        return Center(
                          child: MyText(
                            text: 'No message found',

                            textcolor: Resource.colors.blackColor,
                            fontSize: appSize.width * 0.032,
                            textAlign: TextAlign.left,
                          ),
                        );
                      }
                      var chatData = snapshot.data!.data();
                      List<dynamic> messages = (chatData != null)
                          ? ((chatData as Map)['messages'] as List<dynamic>)
                          : [];
                      return ListView.builder(
                        itemCount: messages.length,
                        itemBuilder: (BuildContext context, int index) {
                          Map<String, dynamic> message = messages[index];
                          MessageModel messageModel =
                          MessageModel.fromJson(message);
                          print(
                              '_ChatScreenState.build user:${firebaseAuth.currentUser!.uid}-${messageModel.sender}');
                          return _buildMessage(
                              messageModel, chatProvider);
                        },
                      );
                    }),
              ),
              // ChatBody(),
              emoji(),
              SizedBox(
                height: 8,
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildMessage(MessageModel messageModel,
      ChatProvider chatProvider) {
    final bool isMe =
        messageModel.sender ==firebaseAuth.currentUser!.uid;
    final BorderRadiusGeometry borderRadius = !isMe
        ? const BorderRadius.only(
      topLeft: Radius.circular(16.0),
      topRight: Radius.circular(16.0),
      bottomRight: Radius.circular(16.0),
    )
        : const BorderRadius.only(
      topLeft: Radius.circular(16.0),
      topRight: Radius.circular(16.0),
      bottomLeft: Radius.circular(16.0),
    );
    return Align(
        alignment: !isMe ? Alignment.topLeft : Alignment.topRight,
        child: messageModel.type == 'text'
            ? Row(
          mainAxisAlignment:
          isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
          children: [
            Container(
              width: messageModel.message!.length > 50
                  ? MediaQuery.of(context).size.width * .9
                  : null,
              margin: const EdgeInsets.symmetric(
                  vertical: 4.0, horizontal: 14.0),
              padding: const EdgeInsets.symmetric(
                  vertical: 8.0, horizontal: 16.0),
              decoration: BoxDecoration(
                color: !isMe
                    ? Colors.grey.withOpacity(.30)
                    : Resource.colors.themeColor,
                borderRadius: borderRadius,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${messageModel.message ?? ''}",
                    maxLines: 100,
                    style: TextStyle(
                      fontFamily: "InterRegular",
                      color: !isMe ? Colors.black : Colors.white,
                      overflow: TextOverflow.ellipsis,
                    ),
                    overflow: TextOverflow.ellipsis,
                    softWrap: true,
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    messageModel.time ?? '',
                    style: TextStyle(
                        fontSize: 10,
                        color: !isMe ? Colors.grey : Colors.white),
                  ),
                ],
              ),
            ),
          ],
        )
            : messageModel.type == 'image'
            ? InkWell(
          onTap: () {
            Get.to(FullImageViewScreen(
              imageUrl: messageModel.message!,
            ));
          },
          child: Column(
            crossAxisAlignment: !isMe
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.end,
            children: [
              Container(
                width: MediaQuery.of(context).size.width / 2,
                height: 300,
                margin: const EdgeInsets.symmetric(
                    vertical: 4.0, horizontal: 14.0),
                padding: const EdgeInsets.symmetric(
                    vertical: 8.0, horizontal: 16.0),
                decoration: BoxDecoration(
                  image: DecorationImage(
                      image: NetworkImage(messageModel.message!),
                      fit: BoxFit.cover),
                  color: !isMe
                      ? Resource.colors.themeColor.withOpacity(.50)
                      : Colors.grey.withOpacity(.30),
                  borderRadius: borderRadius,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                    vertical: 4.0, horizontal: 18.0),
                child: Text(
                  messageModel.time ?? '',
                  style: const TextStyle(
                      fontSize: 10, color: Colors.grey),
                ),
              ),
            ],
          ),
        )
            : Padding(
          padding: EdgeInsets.only(
              left: isMe
                  ? MediaQuery.of(context).size.width * 0.15
                  : 14,
              right: isMe
                  ? 14
                  : MediaQuery.of(context).size.width * 0.15,
              top: 10),
          child: Column(
            crossAxisAlignment: !isMe
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.end,
            children: [
              Container(
                // alignment: Alignment.center,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    borderRadius: borderRadius, color: Colors.white),
                child: VoiceMessageView(
                  backgroundColor: !isMe
                      ? Colors.grey.withOpacity(.20)
                      : Resource.colors.themeColor,
                  size: 45,
                  activeSliderColor:
                  !isMe ? Colors.black : Colors.grey,
                  notActiveSliderColor: Colors.transparent,
                  // notActiveSliderColor: !isMe
                  //     ? Colors.grey.withOpacity(.30)
                  //     : Colors.white.withOpacity(0.30),
                  pauseIcon: Icon(Icons.pause_rounded,
                      color: !isMe
                          ? Colors.black
                          : Resource.colors.themeColor),
                  playIcon: Icon(Icons.play_arrow_rounded,
                      color: !isMe
                          ? Colors.black
                          : Resource.colors.themeColor),
                  // playPauseButtonDecoration: Dec,
                  // playPauseButtonLoadingColor: ,
                  controller: VoiceController(
                    audioSrc: '${messageModel.message}',
                    maxDuration: Duration(seconds: 30),
                    isFile: false,
                    onComplete: () {
                      /// do something on complete
                    },
                    onPause: () {
                      /// do something on pause
                    },
                    onPlaying: () {
                      /// do something on playing
                    },
                  ),
                  innerPadding: 5,
                  cornerRadius: 20,
                  circlesColor: Colors.white,
                  circlesTextStyle: TextStyle(color: Colors.black),
                  counterTextStyle: TextStyle(
                      color: !isMe ? Colors.black : Colors.white),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                    vertical: 4.0, horizontal: 8.0),
                child: Text(
                  messageModel.time ?? '',
                  style: const TextStyle(
                      fontSize: 10, color: Colors.grey),
                ),
              ),
            ],
          ),
        ));
  }
  File? imageUrl;
  getProfileGallery() async {

    var chatProvider = Provider.of<ChatProvider>(context, listen: false);
    try {
      final pickedFile = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 15,
      );
      if (pickedFile != null) {
        final image = File(pickedFile.path);
        imageUrl=File(image.path) ;
        await uploadImageToFirebase().then((value) async{

          chatService.sendMessage(
            context: context,
            type: 'image',
            text: imageLink,
            userId: firebaseAuth.currentUser!.uid,
            receiverId: widget.receiverId!,
            receiverImage: widget.receiverImage,
            receiverName: widget.receiverName,
            receiverEmail: widget.receiverEmail,
            receiverNumber: widget.receiverNumber,
            receiverLocation: widget.receiverLocation,
          );
        });
      }



    } catch (e) {
      print('Failed to pick image: $e');
    }
  }
  Future uploadImageToFirebase() async {
    File fileName = imageUrl!;
    var uuid = Uuid();
    firebase_storage.Reference firebaseStorageRef =
    firebase_storage.FirebaseStorage.instance.ref().child('upload_chat/images+${uuid.v4()}');
    firebase_storage.UploadTask uploadTask = firebaseStorageRef.putFile(fileName);
    firebase_storage.TaskSnapshot taskSnapshot = await uploadTask.whenComplete(()async {
      print(fileName);
      String img = await uploadTask.snapshot.ref.getDownloadURL();



      setState(() {
        imageLink = img;
      });
    });


  }
}

class FullImageViewScreen extends StatelessWidget {
  final String imageUrl;

  FullImageViewScreen({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Image'),
      ),
      body: Center(
        child: Image.network(
          imageUrl,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

}
