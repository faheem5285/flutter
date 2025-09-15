
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:salesafe/screens/auth/signin_screen.dart';
import 'package:salesafe/screens/dashboard/emergencyContact.dart';
import 'package:salesafe/screens/dashboard/privacyPolicy.dart';
import 'package:salesafe/screens/dashboard/send_payment.dart';
import 'package:url_launcher/url_launcher.dart';
import '../screens/dashboard/feedback.dart';
import '../utills/constants.dart';

class DrawerFile extends StatefulWidget {
  const DrawerFile({Key? key}) : super(key: key);

  @override
  _DrawerFileState createState() => _DrawerFileState();
}

class _DrawerFileState extends State<DrawerFile> {

  @override
  Widget build(BuildContext context) {
    var appSize=MediaQuery.of(context).size;
  
    
    return Drawer(

      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: <Widget>[
          StreamBuilder(
            stream: firebaseFirestore.collection("users").doc(firebaseAuth.currentUser!.uid).snapshots(),
            builder: (BuildContext context, AsyncSnapshot<DocumentSnapshot> snapshot) {
              if (snapshot.hasData) {
                var ds = snapshot.data!;
                return UserAccountsDrawerHeader(
                  decoration: BoxDecoration(
                    color: Resource.colors.themeColor,
                  ),
                  accountName: Text(
                    ds.get("UserName"),
                  ),
                  accountEmail: Text(
                    ds.get("Email"),
                  ),
                  onDetailsPressed: () {
                    // Navigator.of(context).push(MaterialPageRoute(
                    //   builder: ((context) => profile()
                    //   ),
                    // ),);
                  },
                  currentAccountPicture: CircleAvatar(
                    radius: 60.0,
                    backgroundImage: NetworkImage(ds.get("imageLink"),),

                  ),
                );
              } else {
                // Return a default widget when there's no data available
                return CircularProgressIndicator(); // You can replace this with any other widget you prefer.
              }
            },
          ),

          SizedBox(height: 7,),
          ListTile(
              leading: Icon(Icons.home,color: Resource.colors.themeColor ,),
              title: Text(
                  "Home",style: TextStyle(
                color: Colors.black,
                  fontSize: appSize.width*0.042,
                fontWeight: FontWeight.bold
              ),
              ),
              onTap:(){
                // Navigator.of(context).push(MaterialPageRoute(
                //   builder: ((context) => HomeScreen()
                //   ),
                // ),
                // );
              }

          ),

          ListTile(
              leading: Icon(Icons.star,color:  Resource.colors.themeColor,),
              title: Text(
                  "Feadback",style: TextStyle(color: Colors.black,
                  fontSize: appSize.width*0.042,
                  fontWeight: FontWeight.bold
                  ),
              ),
              onTap: (){
Get.to(feedback());
              }
          ),
          ListTile(
              leading: Icon(Icons.emergency,color:  Resource.colors.themeColor,),
              title: Text(
                  "Emergency Call",style: TextStyle(color: Colors.black,
                  fontSize: appSize.width*0.042,
                  fontWeight: FontWeight.bold
                  ),
              ),
              onTap: (){
            Get.to(EmergencyContact());

              }
          ),
          ListTile(
              leading: Icon(Icons.monetization_on,color:  Resource.colors.themeColor,),
              title: Text(
                  "Payment Method",style: TextStyle(color: Colors.black,
                  fontSize: appSize.width*0.042,
                  fontWeight: FontWeight.bold
                  ),
              ),
              onTap: (){
            Get.to(AddSlipScreen());

              }
          ),

          ListTile(
              leading: Icon(Icons.article_outlined,color:  Resource.colors.themeColor,),
              title: Text(
                  "Article",style: TextStyle(color: Colors.black,
                  fontSize: appSize.width*0.042,
                  fontWeight: FontWeight.bold
                  ),
              ),
              onTap: (){
                Get.to(PrivacyPolicyScreen());

              }
          ),

          SizedBox(height: appSize.height*0.29,),
          ListTile(
              leading: Icon(Icons.power_settings_new,color:  Resource.colors.themeColor,),
              title: Text(
                  "Logout",style: TextStyle(
                  color: Colors.black,
                fontSize: appSize.width*0.042,
                  fontWeight: FontWeight.bold
              ),
              ),
            onTap: ()async{
              await firebaseAuth.signOut();
              Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => SignInScreen()), (Route<dynamic> route) => false);
            },
          ),

        ],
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
