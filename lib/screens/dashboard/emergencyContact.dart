import 'package:flutter/material.dart';
import 'package:salesafe/customWidgets/mytext.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyContact extends StatefulWidget {
  const EmergencyContact({super.key});

  @override
  State<EmergencyContact> createState() => _EmergencyContactState();
}

class _EmergencyContactState extends State<EmergencyContact> {
  @override
  Widget build(BuildContext context) {
    var appSize=MediaQuery.of(context).size;
    return Scaffold(

      appBar: AppBar(
        backgroundColor
            : Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_back,
              color
                  : Resource.colors.blackColor,
              size: 26,
            )),
        title: MyText(
          text: "Emergency Contact",


          textcolor: Resource.colors.blackColor,
          fontSize: appSize.width*0.042,
          textAlign: TextAlign.left,
        ),
      ),
      backgroundColor: Resource.colors.whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.only(left: appSize.width*0.035,right: appSize.width*0.035,top: appSize.height*0.012,bottom: appSize.height*0.012),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  text: "23/4 Bahawalpur Rd, Saadi Park Mozang Chungi, Lahore",


                  textcolor: Resource.colors.blackColor,
                  fontSize: appSize.width*0.037,
                  textAlign: TextAlign.left,
                ),
                SizedBox(height: appSize.height*0.007,),
                GestureDetector(
                  onTap: (){
                    launchPhoneCall("03014001296 ");
                  },
                  child: Text(
                    "03014001296"
                    ,style: TextStyle(
                    fontFamily: "InterRegular",


                    color: Resource.colors.themeColor,
                    fontSize: appSize.width*0.035,
                  ),
                    textAlign: TextAlign.left,
                  ),
                ),
                SizedBox(height: appSize.height*0.015,),
                MyText(
                  text: "Shop No: 81, Auto Market, Street 4, I-10/3 I 10/3 I-10, Islamabad",


                  textcolor: Resource.colors.blackColor,
                  fontSize: appSize.width*0.037,
                  textAlign: TextAlign.left,
                ),
                SizedBox(height: appSize.height*0.007,),
                GestureDetector(
                  onTap: (){
                    launchPhoneCall("03429810577");
                  },
                  child: Text(
                    "03429810577"
                    ,style: TextStyle(
                    fontFamily: "InterRegular",


                    color: Resource.colors.themeColor,
                    fontSize: appSize.width*0.035,
                  ),
                    textAlign: TextAlign.left,
                  ),
                ),

                SizedBox(height: appSize.height*0.015,),
                MyText(
                  text: "East Canal Road, Service Rd, near Fiasal Hospital, Block B People's Colony No 1, Faisalabad",


                  textcolor: Resource.colors.blackColor,
                  fontSize: appSize.width*0.037,
                  textAlign: TextAlign.left,
                ),
                SizedBox(height: appSize.height*0.007,),
                GestureDetector(
                  onTap: (){
                    launchPhoneCall("03017858903");
                  },
                  child: Text(
                    "03017858903"
                    ,style: TextStyle(
                    fontFamily: "InterRegular",


                    color: Resource.colors.themeColor,
                    fontSize: appSize.width*0.035,
                  ),
                    textAlign: TextAlign.left,
                  ),
                ),


                SizedBox(height: appSize.height*0.015,),
                MyText(
                  text: "Al Mustafa Rd, Rehman Colony, Multan, Punjab",


                  textcolor: Resource.colors.blackColor,
                  fontSize: appSize.width*0.037,
                  textAlign: TextAlign.left,
                ),
                SizedBox(height: appSize.height*0.007,),
                GestureDetector(
                  onTap: (){
                    launchPhoneCall("03066309792");
                  },
                  child: Text(
                    "03066309792"
                    ,style: TextStyle(
                    fontFamily: "InterRegular",


                    color: Resource.colors.themeColor,
                    fontSize: appSize.width*0.035,
                  ),
                    textAlign: TextAlign.left,
                  ),
                ),









              ],
            ),
          ),
        ),
      ),
    );
  }
  void launchPhoneCall(String phoneNumber) async {
    final url = 'tel:$phoneNumber';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}
