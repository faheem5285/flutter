
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:salesafe/Provider/Chat/chat_provider.dart';
import 'package:salesafe/customWidgets/mytext.dart';
import 'package:salesafe/models/Chat/chats_model.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:salesafe/screens/dashboard/Chat/chatScreen.dart';
import 'package:salesafe/services/chat_service.dart';
import 'package:salesafe/utills/constants.dart';
import 'package:salesafe/utills/dte_format.dart';
import '../../../CustomWidgets/customButton.dart';

class AllUsersScreen extends StatefulWidget {
  const AllUsersScreen({Key? key}) : super(key: key);

  @override
  _AllUsersScreenState createState() => _AllUsersScreenState();
}

class _AllUsersScreenState extends State<AllUsersScreen> {
  bool loading = false;
  ChatService chatService = ChatService();

  @override
  Widget build(BuildContext context) {
    var appSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Resource.colors.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
              left: Get.width * 0.04,
              right: Get.width * 0.04,
              top: Get.height * 0.01),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyText(
                    text: "My Chats",
                    textcolor: Resource.colors.blackColor,
                    fontSize: Get.width * 0.042,
                    fontWeight: FontWeight.bold,
                  ),
                  
                ],
              ),
              SizedBox(
                height: Get.height * 0.04,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyText(
                    text: "Recent Chats",
                    textcolor: Resource.colors.blackColor,
                    fontSize: Get.width * 0.04,
                    fontWeight: FontWeight.w500,
                  ),
                  InkWell(
                    onTap: () {
                      if (!loading)
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: Center(
                                  child: Text(
                                    'Clear Conservation',
                                    style: TextStyle(
                                        color: Resource.colors.themeColor,
                                        fontWeight: FontWeight.bold),
                                  )),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Do you really want to delete this ',style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.normal),),
                                  Text(
                                    'conversation?',style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.normal),),
                                ],
                              ),
                              actions: [
                                Row(
                                  mainAxisAlignment:MainAxisAlignment.end,
                                  children: [
                                    AppButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      color: Resource.colors.whiteColor,
                                      width: appSize.width* 0.25,
                                      height: appSize.height* 0.05,
                                      textColor: Colors.black,
                                      text: "Cancel",
                                    ),
                                    SizedBox(width: 50,),
                                    AppButton(
                                      onPressed: () async {
                                        Navigator.of(context).pop();
                                        setState(() {
                                          loading = true;
                                        });
                                        await chatService
                                            .clearCurrentUserInbox(
                                            context: context)
                                            .then((value) {
                                          setState(() {
                                            loading = false;
                                          });
                                        });
                                      },
                                      color: Resource.colors.themeColor,
                                      width: appSize.width* 0.25,
                                      height: appSize.height* 0.05,
                                      textColor: Colors.white,
                                      text: "Delete",
                                    ),
                                  ],
                                )
                              ],
                            );
                          },
                        );
                    },
                    child: MyText(
                      text: "Clear all",
                      textcolor: Resource.colors.themeColor,
                      fontSize: Get.width * 0.04,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: Get.height * 0.03,
              ),
          Consumer<ChatProvider>(builder: (context, chatPro, _) {
            return Expanded(
              child: StreamBuilder<List<ChatsModel>>(
                  stream: chatService.convertFutureToStream(
                      chatService.getAllChats(
                          firebaseAuth.currentUser!.uid)),
                  builder: (BuildContext context,
                      AsyncSnapshot<List<ChatsModel>> snapshot) {
                    if (snapshot.hasError) {
                      return Text('Error: ${snapshot.error}');
                    }

                    if (snapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(
                          child: CupertinoActivityIndicator());
                    }

                    if (snapshot.hasData) {
                      if (snapshot.data!.isEmpty) {
                        return Center(
                          child: MyText(
                            text: 'No Chat found',

                            textcolor: Resource.colors.blackColor,
                            fontSize: 18,
                            textAlign: TextAlign.left,
                          ),
                        );
                      }
                    }
                    return loading
                        ? Center(child: CupertinoActivityIndicator())
                        : ListView.builder(
                        physics: BouncingScrollPhysics(),
                        scrollDirection: Axis.vertical,
                        itemCount: snapshot.data?.length,
                        itemBuilder:
                            (BuildContext context, int index) {
                          ChatsModel? chat = snapshot.data?[index];
                          return InkWell(
                            onTap: () {
                              Get.to(ChatScreen(
                                receiverNumber:
                                chat.employeeModel?.number ?? '',
                                receiverLocation:
                                chat.employeeModel?.location ??
                                    '',
                                receiverEmail:
                                chat.employeeModel?.email ?? '',
                                receiverImage:
                                chat.employeeModel?.image ?? '',
                                receiverName:
                                chat.employeeModel?.name ?? '',
                                receiverId:
                                chat.employeeModel?.id ?? '',
                              ));
                            },
                            child: Column(
                              children: [
                                Container(
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment
                                        .spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          // TODO: Get Employee Image
                                          (chat?.employeeModel
                                              ?.image !=
                                              null &&
                                              chat?.employeeModel
                                                  ?.image !=
                                                  '')
                                              ? CircleAvatar(
                                              radius: 28,
                                              backgroundImage:
                                              NetworkImage(chat!
                                                  .employeeModel!
                                                  .image!))
                                              : CircleAvatar(
                                            radius: 28,
                                            backgroundImage:
                                            AssetImage(
                                              'assets/images/avatar.png',
                                            ),
                                          ),
                                          SizedBox(width: 12),
                                          Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment
                                                .start,
                                            children: [
                                              SizedBox(height: 8),
                                              // TODO: Get Employee name
                                              MyText(
                                                text:
                                                "${chat?.employeeModel?.name}",
                                                textcolor: Resource
                                                    .colors
                                                    .blackColor,
                                                fontSize:
                                                Get.width * 0.034,
                                                fontWeight:
                                                FontWeight.w700,

                                              ),
                                              SizedBox(height: 7),
                                              MyText(
                                                text: chat!.lastMessage!
                                                    .length <
                                                    20
                                                    ? "${chat.lastMessage ?? ''}"
                                                    : "${chat.lastMessage?.substring(0, 20)}....",
                                                textcolor: Resource
                                                    .colors
                                                    .blackColor,
                                                fontSize:
                                                Get.width * 0.032,
                                                fontWeight:
                                                FontWeight.w400,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.end,
                                        children: [
                                          // CircleAvatar(
                                          //     radius: 8,
                                          //     backgroundColor: Resource
                                          //         .colors.themeColor,
                                          //     child: AppText(
                                          //       text: "",
                                          //       textcolor: Resource
                                          //           .colors.whiteColor,
                                          //       fontSize:
                                          //           Get.width * 0.026,
                                          //       textAlign:
                                          //           TextAlign.center,
                                          //       fontWeight:
                                          //           FontWeight.bold,
                                          //     )),
                                          // SizedBox(
                                          //   height: 5,
                                          // ),
                                          MyText(
                                            text:
                                            "${DateFormatMethods().getFormatTimeFromDateTime(DateTime.parse(chat.lastMessageTime!))}",
                                            textcolor:
                                            Resource.colors.lightGrey,
                                            fontSize:
                                            Get.width * 0.03,
                                            textAlign:
                                            TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 15,
                                )
                              ],
                            ),
                          );
                        });
                  }),
            );
          })
            ],
          ),
        ),
      ),
    );
  }
}
