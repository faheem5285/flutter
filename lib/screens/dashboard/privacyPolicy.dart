import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salesafe/customWidgets/mytext.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:salesafe/screens/dashboard/addnewArticle.dart';
import 'package:salesafe/utills/constants.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  @override
  Widget build(BuildContext context) {

    var appSize=MediaQuery.of(context).size;
    return Scaffold(
floatingActionButton: FloatingActionButton(
  backgroundColor: Resource.colors.themeColor,
  child: Icon(Icons.add,color: Colors.white,),
  onPressed: (){
Get.to(AddNewArticle());
  },
),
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
          text: "Article",


          textcolor: Resource.colors.blackColor,
          fontSize: appSize.width*0.042,
          textAlign: TextAlign.left,
        ),
      ),
      backgroundColor: Resource.colors.whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
//           child: Padding(
//             padding:  EdgeInsets.only(left: appSize.width*0.035,right: appSize.width*0.035,top: appSize.height*0.012,bottom: appSize.height*0.012),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 MyText(
//                   text: "How to change car wheel",
//
// fontWeight: FontWeight.w700,
//                   textcolor: Resource.colors.blackColor,
//                   fontSize: appSize.width*0.037,
//                   textAlign: TextAlign.left,
//                 ),
//                 SizedBox(height: appSize.height*0.007,),
//                 Text(
//                   " Changing a car wheel can seem like a daunting task, but with the right steps, it's definitely doable! Here's a step-by-step guide to help you through the process:"
//                 ,style: TextStyle(
//                   fontFamily: "InterRegular",
//
//
//                   color: Resource.colors.blackColor,
//                   fontSize: appSize.width*0.035,
//                 ),
//                   textAlign: TextAlign.left,
//                 ),
//                 SizedBox(height: appSize.height*0.012,),
//                 MyText(
//                   text: "1. Find a safe location: ",
//
//
//                   textcolor: Resource.colors.blackColor,
//                   fontSize: appSize.width*0.037,
//                   textAlign: TextAlign.left,
//                   fontWeight: FontWeight.w500,
//                 ),
//                 SizedBox(height: appSize.height*0.007,),
//                 Text(
//                   "Move your car to a flat, stable surface, away from traffic.",
//                   style: TextStyle(
//                     fontFamily: "InterRegular",
//
//
//                     color: Resource.colors.blackColor,
//                     fontSize: appSize.width*0.035,
//                   ),
//                   textAlign: TextAlign.left,
//                 ),
//
//
//                 SizedBox(height: appSize.height*0.012,),
//                 MyText(
//                   text: "2. Engine",
//
//
//                   fontWeight: FontWeight.w500,
//                   textcolor: Resource.colors.blackColor,
//                   fontSize: appSize.width*0.037,
//                   textAlign: TextAlign.left,
//                 ),
//                 SizedBox(height: appSize.height*0.007,),
//                 Text(
//                   "Turn off the engine and engage the parking brake.",
//                   style: TextStyle(
//                     fontFamily: "InterRegular",
//
//
//                     color: Resource.colors.blackColor,
//                     fontSize: appSize.width*0.035,
//                   ),
//                   textAlign: TextAlign.left,
//                 ),
//
//
//
//                 SizedBox(height: appSize.height*0.012,),
//                 MyText(
//                   text: "3. Gather the necessary tools:",
//
//
//                   fontWeight: FontWeight.w500,
//                   textcolor: Resource.colors.blackColor,
//                   fontSize: appSize.width*0.037,
//                   textAlign: TextAlign.left,
//                 ),
//                 SizedBox(height: appSize.height*0.007,),
//                 Text(
//                   "Lug wrench (or tire iron), spare tire, and car jack.",
//                   style: TextStyle(
//                     fontFamily: "InterRegular",
//
//
//                     color: Resource.colors.blackColor,
//                     fontSize: appSize.width*0.035,
//                   ),
//                   textAlign: TextAlign.left,
//                 ),
//
//
//                 SizedBox(height: appSize.height*0.012,),
//                 MyText(
//                   text: "4. Loosen the lug nuts:",
//
//
//                   fontWeight: FontWeight.w500,
//                   textcolor: Resource.colors.blackColor,
//                   fontSize: appSize.width*0.037,
//                   textAlign: TextAlign.left,
//                 ),
//                 SizedBox(height: appSize.height*0.007,),
//                 Text(
//                   "Before you jack up the car, loosen the lug nuts on the flat tire with the lug wrench. Turn them counterclockwise until they're loose, but don't remove them yet.",
//                   style: TextStyle(
//                     fontFamily: "InterRegular",
//
//
//                     color: Resource.colors.blackColor,
//                     fontSize: appSize.width*0.035,
//                   ),
//                   textAlign: TextAlign.left,
//                 ),
//
//
//                 SizedBox(height: appSize.height*0.012,),
//                 MyText(
//                   text: "5. Jack up the car:",
//
//
//                   fontWeight: FontWeight.w500,
//                   textcolor: Resource.colors.blackColor,
//                   fontSize: appSize.width*0.037,
//                   textAlign: TextAlign.left,
//                 ),
//                 SizedBox(height: appSize.height*0.007,),
//                 Text(
//                   "Position the jack under the car's frame and raise it until the flat tire is off the ground. Make sure the jack is stable and sturdy.",
//                   style: TextStyle(
//                     fontFamily: "InterRegular",
//
//
//                     color: Resource.colors.blackColor,
//                     fontSize: appSize.width*0.035,
//                   ),
//                   textAlign: TextAlign.left,
//                 ),
//
//                 SizedBox(height: appSize.height*0.012,),
//                 MyText(
//                   text: "6. Remove the lug nuts:",
//
//
//                   fontWeight: FontWeight.w500,
//                   textcolor: Resource.colors.blackColor,
//                   fontSize: appSize.width*0.037,
//                   textAlign: TextAlign.left,
//                 ),
//                 SizedBox(height: appSize.height*0.007,),
//                 Text(
//                   "Now that the car is raised, you can remove the lug nuts from the flat tire. Turn them counterclockwise and set them aside in a safe place.",
//                   style: TextStyle(
//                     fontFamily: "InterRegular",
//
//
//                     color: Resource.colors.blackColor,
//                     fontSize: appSize.width*0.035,
//                   ),
//                   textAlign: TextAlign.left,
//                 ),
//
//
//                 SizedBox(height: appSize.height*0.012,),
//                 MyText(
//                   text: "7.  Remove the flat tire:",
//
//
//                   fontWeight: FontWeight.w500,
//                   textcolor: Resource.colors.blackColor,
//                   fontSize: appSize.width*0.037,
//                   textAlign: TextAlign.left,
//                 ),
//                 SizedBox(height: appSize.height*0.007,),
//                 Text(
//                   "Carefully pull the flat tire straight off the wheel hub and set it aside.",
//                   style: TextStyle(
//                     fontFamily: "InterRegular",
//
//
//                     color: Resource.colors.blackColor,
//                     fontSize: appSize.width*0.035,
//                   ),
//                   textAlign: TextAlign.left,
//                 ),
//
//                 SizedBox(height: appSize.height*0.012,),
//                 MyText(
//                   text: "8. Install the spare tire: ",
//
//
//                   fontWeight: FontWeight.w500,
//                   textcolor: Resource.colors.blackColor,
//                   fontSize: appSize.width*0.037,
//                   textAlign: TextAlign.left,
//                 ),
//                 SizedBox(height: appSize.height*0.007,),
//                 Text(
//                   "Place the spare tire onto the wheel hub and hand tighten the lug nuts. Make sure it's securely seated and centered.",
//                   style: TextStyle(
//                     fontFamily: "InterRegular",
//
//
//                     color: Resource.colors.blackColor,
//                     fontSize: appSize.width*0.035,
//                   ),
//                   textAlign: TextAlign.left,
//                 ),
//
//
//
//                 SizedBox(height: appSize.height*0.012,),
//                 MyText(
//                   text: "2. Tighten the lug nuts: ",
//
//
//                   fontWeight: FontWeight.w500,
//                   textcolor: Resource.colors.blackColor,
//                   fontSize: appSize.width*0.037,
//                   textAlign: TextAlign.left,
//                 ),
//                 SizedBox(height: appSize.height*0.007,),
//                 Text(
//                   "Lower the car to the ground and use the lug wrench to tighten the lug nuts in a star pattern (tightening one lug nut a little, then moving to the next one, and so on).",
//                   style: TextStyle(
//                     fontFamily: "InterRegular",
//
//
//                     color: Resource.colors.blackColor,
//                     fontSize: appSize.width*0.035,
//                   ),
//                   textAlign: TextAlign.left,
//                 ),
//
//
//                 SizedBox(height: appSize.height*0.012,),
//                 MyText(
//                   text: "10. Drive carefully: ",
//
//
//                   fontWeight: FontWeight.w500,
//                   textcolor: Resource.colors.blackColor,
//                   fontSize: appSize.width*0.037,
//                   textAlign: TextAlign.left,
//                 ),
//                 SizedBox(height: appSize.height*0.007,),
//                 Text(
//                   "Drive carefully to a tire repair shop to have the flat tire repaired or replaced.",
//                   style: TextStyle(
//                     fontFamily: "InterRegular",
//
//
//                     color: Resource.colors.blackColor,
//                     fontSize: appSize.width*0.035,
//                   ),
//                   textAlign: TextAlign.left,
//                 ),
//                 SizedBox(height: appSize.height*0.01,),
//                 Text(
//                   "Remember to always refer to your car's owner's manual for specific instructions on how to change a wheel for your particular vehicle. If you're not comfortable changing the wheel yourself, don't hesitate to seek help from a professional mechanic or roadside assistance service.",
//                   style: TextStyle(
//                     fontFamily: "InterRegular",
//
//
//                     color: Resource.colors.blackColor,
//                     fontSize: appSize.width*0.035,
//                   ),
//                   textAlign: TextAlign.left,
//                 ),
//               ],
//             ),
//           ),
        child: StreamBuilder(
            stream: firebaseFirestore.collection("article").snapshots(),
            builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
              if (snapshot.hasData) {
                return snapshot.data!.size == 0
                    ? Center(child: Text("No Posts"))
                    : Container(
                  margin: EdgeInsets.only(
                      left: appSize.width * 0.05, right: appSize.width * 0.05, top: appSize.height * 0.02),
                  height: appSize.height * 0.8,
                  width: appSize.width,
                  child: ListView.builder(

                    shrinkWrap: true,
                    itemCount: snapshot.data!.docs.length,

                    itemBuilder: (context, index) {
                      //All data get
                      var ds = snapshot.data!.docs[index];
                      return GestureDetector(
                        onTap: () {},
                        child:Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                          MyText(
                  text: ds.get("title"),


                  textcolor: Resource.colors.blackColor,
                  fontSize: appSize.width*0.037,
                  textAlign: TextAlign.left,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: appSize.height*0.007,),
                Text(
                 ds.get("description"),
                  style: TextStyle(
                    fontFamily: "InterRegular",


                    color: Resource.colors.blackColor,
                    fontSize: appSize.width*0.035,
                  ),
                  textAlign: TextAlign.left,
                ),

                          ],
                        )
                      );
                    },
                  ),
                );
              }
              else if (snapshot.hasError) {
                return Center(child: Icon(Icons.error_outline));
              }
              else {
                return Center(child: CircularProgressIndicator());
              }
            }),
        ),
      ),
    );
  }
}
