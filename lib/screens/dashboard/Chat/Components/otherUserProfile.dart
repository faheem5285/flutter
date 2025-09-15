import 'package:flutter/material.dart';
import 'package:salesafe/customWidgets/mytext.dart';
import 'package:salesafe/resources/resources.dart';


class OtherUserProfileScreen extends StatefulWidget {
  const OtherUserProfileScreen({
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
  State<OtherUserProfileScreen> createState() => _OtherUserProfileScreenState();
}

class _OtherUserProfileScreenState extends State<OtherUserProfileScreen> {
  @override
  Widget build(BuildContext context) {
    var appSize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_back,
              color: Resource.colors.blackColor,
              size: 28,
            )),
        title: MyText(
          text: "User Details",

          textcolor: Resource.colors.blackColor,
          fontSize: appSize.width * 0.042,
          textAlign: TextAlign.left,
        ),
      ),
      backgroundColor: Resource.colors.whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
                left: appSize.width * 0.035,
                right: appSize.width * 0.035,
                top: appSize.height * 0.012,
                bottom: appSize.height * 0.012),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: (widget.receiverImage != null &&
                          widget.receiverImage != '')
                      ? CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(widget.receiverImage!))
                      : CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage(
                            'assets/images/avatar.png',
                          ),
                        ),
                ),
                SizedBox(
                  height: appSize.height * 0.03,
                ),
                MyText(
                  text: "Name",

                  textcolor: Resource.colors.blackColor,
                  fontSize: appSize.width * 0.037,
                  textAlign: TextAlign.left,
                ),
                SizedBox(
                  height: appSize.height * 0.007,
                ),
                Text(
                  "${widget.receiverName}",
                  style: TextStyle(
                    fontFamily: "InterRegular",
                    color: Resource.colors.greyColor,
                    fontSize: appSize.width * 0.035,
                  ),
                  textAlign: TextAlign.left,
                ),
                SizedBox(
                  height: appSize.height * 0.01,
                ),
                MyText(
                  text: "Email",
                  textcolor: Resource.colors.blackColor,
                  fontSize: appSize.width * 0.037,
                  textAlign: TextAlign.left,
                ),
                SizedBox(
                  height: appSize.height * 0.007,
                ),
                Text(
                  "${widget.receiverEmail}",
                  style: TextStyle(
                    fontFamily: "InterRegular",
                    color: Resource.colors.greyColor,
                    fontSize: appSize.width * 0.035,
                  ),
                  textAlign: TextAlign.left,
                ),
                SizedBox(
                  height: appSize.height * 0.01,
                ),
                MyText(
                  text: "Mobile Number",

                  textcolor: Resource.colors.blackColor,
                  fontSize: appSize.width * 0.037,
                  textAlign: TextAlign.left,
                ),
                SizedBox(
                  height: appSize.height * 0.007,
                ),
                Text(
                  "${widget.receiverNumber}",
                  style: TextStyle(
                    fontFamily: "InterRegular",
                    color: Resource.colors.greyColor,
                    fontSize: appSize.width * 0.035,
                  ),
                  textAlign: TextAlign.left,
                ),
                SizedBox(
                  height: appSize.height * 0.01,
                ),
                MyText(
                  text: "Location",
                  textcolor: Resource.colors.blackColor,
                  fontSize: appSize.width * 0.037,
                  textAlign: TextAlign.left,
                ),
                SizedBox(
                  height: appSize.height * 0.007,
                ),
                Text(
                  "${widget.receiverLocation}",
                  style: TextStyle(
                    fontFamily: "InterRegular",
                    color: Resource.colors.greyColor,
                    fontSize: appSize.width * 0.035,
                  ),
                  textAlign: TextAlign.left,
                ),
                SizedBox(
                  height: appSize.height * 0.015,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
