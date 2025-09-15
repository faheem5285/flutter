import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:salesafe/customWidgets/mytext.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:salesafe/screens/dashboard/Chat/chatScreen.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../utills/constants.dart';

int grandTotal = 0;
int counter = 0;

class ImageDetail extends StatefulWidget {
  String imageLink;
  String title;
  String desc;
  String senderName;
  String senderImage;
  String id;
  String senderId;
  Timestamp time;
  String phoneNumber;
  String price;
  String categoryName;
  String email;
  String location;
  ImageDetail(
      {Key? key,
      required this.imageLink,
      required this.title,
      required this.desc,
      required this.senderImage,
      required this.senderName,
      required this.id,
      required this.senderId,
      required this.time,
      required this.phoneNumber,
      required this.price,
      required this.categoryName,
      required this.email,
      required this.location})
      : super(key: key);

  @override
  _ImageDetailState createState() => _ImageDetailState();
}

class _ImageDetailState extends State<ImageDetail> {
  DateTime? dateTime;
  String? formattedDate;
  String? displayDate;
  Map<String, dynamic>? user;
  Map<String, dynamic>? data;
  var name;
  var image;
  List<dynamic>? reviews;
  var userId;
  @override
  void initState() {
    super.initState();
    dateTime = widget.time.toDate();
    formattedDate = DateFormat('dd MMM yyyy').format(dateTime!);
    displayDate = formattedDate;
    FirebaseFirestore.instance
        .collection("users")
        .doc(firebaseAuth.currentUser!.uid)
        .get()
        .then((value) {
      setState(() {
        data = value.data();
        print("nameeeee$name");
        if (data != null) {
          // Assuming 'reviews' is the key for the list of reviews
          name = data!['userName'];
          print("nameeeee$name");
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    grandTotal = counter * int.parse(widget.price);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Resource.colors.themeColor,
        leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            )),
      ),
      backgroundColor: Colors.white,
      bottomNavigationBar: widget.senderId == firebaseAuth.currentUser!.uid
          ? SizedBox()
          : Container(
              height: Get.height * 0.070,
              padding: EdgeInsets.only(
                bottom: Get.height * 0.015,
                left: 15,
                right: 15,
              ),
              child: Center(
                child: Container(
                  height: Get.height * 0.06,
                  width: Get.width * 0.7,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10))),
                  child: MaterialButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      child: Text(
                        'Review',
                        style: TextStyle(
                            color: Colors.white, fontSize: Get.width * 0.035),
                      ),
                      color: Resource.colors.themeColor,
                      onPressed: () {
                        Get.bottomSheet(_getOTPBottomSheet(
                          context,
                        ));
                      }),
                ),
              ),
            ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: Get.height * 0.01,
                width: Get.width,
                child: StreamBuilder(
                    stream: firebaseFirestore
                        .collection("users")
                        .doc(firebaseAuth.currentUser!.uid)
                        .snapshots(),
                    builder: (BuildContext context,
                        AsyncSnapshot<DocumentSnapshot> snapshot) {
                      if (snapshot.hasData) {
                        var ds = snapshot.data!;
                        name = ds.get("UserName");
                        image = ds.get("imageLink");
                        return SizedBox();
                      } else if (snapshot.hasError) {
                        return Center(child: const Icon(Icons.error_outline));
                      } else {
                        return Center(child: CircularProgressIndicator());
                      }
                    }),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    top: 25, bottom: 10, left: 10, right: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundImage: NetworkImage(widget.senderImage),
                        ),
                        SizedBox(
                          width: 15,
                        ),
                        Text(
                          widget.senderName,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        widget.senderId == firebaseAuth.currentUser!.uid
                            ? SizedBox()
                            : InkWell(
                                onTap: () {
                                  Get.to(ChatScreen(
                                    receiverEmail: widget.email ?? '',
                                    receiverLocation: widget.location,
                                    receiverNumber: widget.phoneNumber ?? '',
                                    receiverImage: widget.senderImage ?? '',
                                    receiverName: widget.senderName ?? '',
                                    receiverId: widget.senderId ?? '',
                                  ));
                                },
                                child: Image.asset(
                                  "assets/images/message_icon.png",
                                  width: 40,
                                ),
                              ),
                        SizedBox(width: 10),
                        widget.senderId == firebaseAuth.currentUser!.uid
                            ? SizedBox()
                            : InkWell(
                                onTap: () {
                                  launchPhoneCall(widget.phoneNumber);
                                },
                                child: Image.asset(
                                  "assets/images/call_icon.png",
                                  width: 40,
                                ),
                              ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  widget.title,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10, top: 3),
                child: Text(
                  widget.desc,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 15,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Price:",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      Text(
                        "${widget.price}Pkr",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: GestureDetector(
                        onTap: () {
                          Share.share(
                              "Seller Name:  ${widget.senderName}\n Service Name:  ${widget.title}\n Service Image:   ${widget.imageLink} \nService Price: ${widget.price}\nService Provider:  ${widget.phoneNumber}");
                        },
                        child: Icon(
                          Icons.share,
                          color: Resource.colors.themeColor,
                          size: Get.width * 0.05,
                        )),
                  )
                ],
              ),
              FadeInImage(
                placeholder: AssetImage(
                    "assets/images/infinity.gif"), // Replace with your loading indicator image
                image: NetworkImage(widget.imageLink),
              ),
              SizedBox(
                height: 5,
              ),
              Text(
                displayDate!,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(
                height: 10,
              ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Reviews",
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),

              Container(
                  height: Get.height * 0.25,
                  child: StreamBuilder(
                    stream: FirebaseFirestore.instance
                        .collection("posts")
                        .doc(widget.id)
                        .snapshots(),
                    builder:
                        (context, AsyncSnapshot<DocumentSnapshot> snapshot) {
                      var time;
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return CircularProgressIndicator(); // or any loading indicator
                      }

                      if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}');
                      }

                      // If snapshot has data, update user and reviews
                      if (snapshot.hasData) {
                        user = snapshot.data!.data() as Map<String, dynamic>?;
                        if (user != null) {
                          reviews = user!['reviews'];
                          userId = user!['userId'];
                          time = user!['time'];
                          dateTime = time.toDate();
                          formattedDate =
                              DateFormat('dd MMM yyyy').format(dateTime!);
                        }
                      }

                      return reviews == null
                          ? Center(child: MyText( text: 'No reviews available',textcolor: Colors.black,))
                          : ListView.builder(
                              itemCount: reviews!.length,
                              itemBuilder: (context, index) {
                                // Access individual review data here
                                // Assuming each review is a Map<String, dynamic>
                                Map<String, dynamic> review = reviews![index];
                                // Example: accessing review data
                                String reviewText = review['reviewName'];
                                var name = review['name'] ?? "";
                                var image = review['userImage'] ?? "";

                                // Return UI elements based on review data
                                return Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 25,
                                            backgroundImage:
                                                NetworkImage(image),
                                          ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          MyText(
                                            text: name.toString(),
                                            fontWeight: FontWeight.w800,
                                            fontSize: Get.width * 0.042,
                                            textcolor: Colors.black,
                                          ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          MyText(
                                            text: formattedDate.toString(),
                                            fontWeight: FontWeight.w300,
                                            fontSize: Get.width * 0.027,
                                            textcolor: Colors.black,
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(
                                            left: Get.width * 0.13,
                                            right: Get.width * 0.1),
                                        child: Text(
                                          reviewText.toString(),
                                          style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            fontSize: Get.width * 0.03,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(
                                            left: 15, right: 15),
                                        child: Divider(
                                          color: Colors.grey,
                                        ),
                                      )
                                    ],
                                  ),
                                );
                              },
                            );
                    },
                  ))
            ],
          ),
        ),
      ),
    );
  }

  void launchWhatsApp({
    required String phone,
    required String message,
  }) async {
    String url() {
      if (Platform.isAndroid) {
        return "https://wa.me/$phone:/?text=${Uri.parse(message)}";
      } else {
        return "https://send?phone=$phone&text=${Uri.parse(message)}";
      }
    }

    if (await canLaunch(url())) {
      await launch(url());
    } else {
      throw 'Could not launch ${url()}';
    }
  }

  void launchSms({
    required String phone,
    required String message,
  }) async {
    String url() {
      if (Platform.isAndroid) {
        return '$phone?body=hello%20there';
      } else {
        return "https://send?phone=$phone&text=${Uri.parse(message)}";
      }
    }

    if (await canLaunch(url())) {
      await launch(url());
    } else {
      throw 'Could not launch ${url()}';
    }
  }

  void launchPhoneCall(String phoneNumber) async {
    final url = 'tel:$phoneNumber';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  Widget _getOTPBottomSheet(
    context,
  ) {
    TextEditingController desCon = TextEditingController();

    {
      return GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
          Get.forceAppUpdate();
        },
        child: Container(
            padding: EdgeInsets.all(Get.height * 0.02),
            height: Get.height * 0.45,
            width: Get.width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                  topRight: Radius.circular(Get.height * 0.06),
                  topLeft: Radius.circular(Get.height * 0.06)),
              color: Resource.colors.whiteColor,
            ),
            child: Padding(
              padding: EdgeInsets.only(
                  left: Get.width * 0.05, right: Get.width * 0.05),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Please write a review",
                        style: TextStyle(
                            fontWeight: FontWeight.w400,
                            color: Resource.colors.blackColor,
                            fontSize: Get.height * 0.021),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(
                      height: Get.height * 0.01,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        controller: desCon,
                        keyboardType: TextInputType.text,
                        validator: MultiValidator([
                          RequiredValidator(errorText: "Review required"),
                        ]),
                        maxLines: 5,
                        maxLength: 500,

                        style: TextStyle(
                          color: Colors.black,
                          fontSize: Get.height * 0.018,
                        ),

                        //     controller: _email,
                        decoration: InputDecoration(
                          hintText: 'Review',
                          fillColor: const Color(0XFFEFF2F1),
                          filled: true,
                          hintStyle:
                              TextStyle(color: Colors.black.withOpacity(.70)),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color(0XFFEFF2F1).withOpacity(.20),
                                width: 0.5),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: Color(0XFFEFF2F1).withOpacity(.40),
                                  width: 1),
                              borderRadius: BorderRadius.circular(10.0)),
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: Resource.colors.blueColor, width: 1),
                              borderRadius: BorderRadius.circular(10.0)),
                        ),
                      ),
                    ),
                    Center(
                      child: Container(
                        height: Get.height * 0.066,
                        width: Get.width * 0.54,
                        margin: EdgeInsets.only(
                          top: Get.height * 0.03,
                        ),
                        child: MaterialButton(
                          onPressed: () async {
                            if (desCon.text.isNotEmpty) {
                              // Update Firestore with the review
                              firebaseFirestore
                                  .collection("posts")
                                  .doc(widget.id)
                                  .update({
                                "reviews": FieldValue.arrayUnion([
                                  {
                                    "userId": firebaseAuth.currentUser!.uid,
                                    "name": name.toString(),
                                    "userImage": image,
                                    "reviewName": desCon.text.trim(),
                                    "time": DateTime.now(),
                                  }
                                ])
                              }).then((value) {
                                // Clear the review text field after submitting
                                desCon.clear();
                                Navigator.pop(context);
                                // Show success message or perform other actions
                              }).catchError((error) {
                                // Handle error
                              });
                            } else {
                              // Show error message indicating that review text is required
                            }
                          },
                          color: Resource.colors.themeColor,
                          textColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            "Add Review",
                            style: TextStyle(
                                fontFamily: 'PTSans',
                                fontSize: Get.width * 0.042,
                                color: Colors.white,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )),
      );
    }
  }
}
