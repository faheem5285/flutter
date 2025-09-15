
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';
import 'package:salesafe/customWidgets/mybutton.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:salesafe/screens/dashboard/profile/profileupdate_screen.dart';
import '../../../utills/constants.dart';





class ProfileScreen extends StatefulWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  ProfileScreen({Key? key,required this.scaffoldKey}) : super(key: key);

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? imageUrl;
  String? imageLink;
  @override
  Widget build(BuildContext context) {
    var appSize=MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        title: Text(
          "Profile",
          style: TextStyle(
              color: Colors.white,
              fontSize: appSize.width * 0.052,
              fontWeight: FontWeight.w500),
        ),
        backgroundColor: Resource.colors.themeColor,
        leading: Builder(
          builder: (context) => Container(
            child: GestureDetector(
                onTap: () {
                  setState(() {});
                  widget.scaffoldKey.currentState!.openDrawer();
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(Icons.menu,color: Colors.white,size: 29,),
                )),
          ),
        ),

      ),
      body: SingleChildScrollView(
        child: SafeArea(
            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StreamBuilder(
                    stream: firebaseFirestore.collection("users").doc(firebaseAuth.currentUser!.uid).snapshots(),
                    builder: (BuildContext context, AsyncSnapshot<DocumentSnapshot> snapshot) {
                      if (snapshot.hasData) {
                        var ds= snapshot.data!;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                          Stack(
                            children: [
                              Container(
                                height: appSize.height*0.14,
                              width: appSize.width,                      decoration: BoxDecoration(
                                  color: Resource.colors.themeColor,
                                  borderRadius: BorderRadius.only(bottomRight: Radius.circular(20),bottomLeft: Radius.circular(20))
                                ),

                              ),
                              Center(
                                child: Container(
                                  margin: EdgeInsets.only(top: appSize.height*0.06),
                                    height: appSize.height*0.14,
                                    width: appSize.width*.28,
                                    decoration:BoxDecoration(
                                        color: Resource.colors.themeColor,

                                        shape: BoxShape.circle) ,
                                    child:
                                    CircleAvatar(
                                      radius: 80,
                                      backgroundColor:Resource.colors.themeColor,
                                      backgroundImage: NetworkImage(ds.get("imageLink"),scale: 10,),
                                    )
                                ),
                              ),
                            ],
                          ),

                          Align(
                            alignment: Alignment.topRight,
                            child: GestureDetector(
                              onTap: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>UserUpdateScreen(
                                    id: ds.id,
                                    username:ds.get("UserName"),
                                    image :ds.get("imageLink"),
                                    phone:ds.get("phoneNumber")

                                )));
                              },
                              child: Container(
                                margin: EdgeInsets.all(6),
                                alignment: Alignment.center,
                                height: appSize.height*0.05,width: appSize.width*0.1,
                                decoration: BoxDecoration(
                                  color: Resource.colors.themeColor,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(Icons.edit,color: Colors.white,),
                              ),
                            ),
                          ),
                          SizedBox(height: appSize.height*0.02,),

                          Padding(
                            padding:  EdgeInsets.only(left: appSize.width*0.04,top: appSize.height*0.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Username",style: TextStyle(color: Colors.black,fontSize: appSize.width*0.042,fontWeight: FontWeight.w700),textAlign: TextAlign.center,),
                                SizedBox(height: appSize.height*0.005,),
                                Text
                                  (ds.get("UserName"),
                                  style: TextStyle(color: Colors.grey,fontSize: appSize.width*0.039,fontWeight: FontWeight.w300),textAlign: TextAlign.center,),

                                SizedBox(height: appSize.height*0.02,),
                                Text("Email",style: TextStyle(color: Colors.black,fontSize: appSize.width*0.042,fontWeight: FontWeight.w700),textAlign: TextAlign.center,),
                                SizedBox(height: appSize.height*0.005,),
                                Text
                                  (ds.get("Email"),
                                  style: TextStyle(color: Colors.grey,fontSize: appSize.width*0.039,fontWeight: FontWeight.w300),textAlign: TextAlign.center,),

                                SizedBox(height: appSize.height*0.02,),
                                Text("Phone Number",style: TextStyle(color: Colors.black,fontSize: appSize.width*0.042,fontWeight: FontWeight.w700),textAlign: TextAlign.center,),
                                SizedBox(height: appSize.height*0.005,),
                                Text
                                  (ds.get("phoneNumber"),
                                  style: TextStyle(color: Colors.grey,fontSize: appSize.width*0.039,fontWeight: FontWeight.w300),textAlign: TextAlign.center,),

                                SizedBox(height: appSize.height*0.02,),
                                SizedBox(height: appSize.height*0.02,),
                              Padding(
                                padding:  EdgeInsets.only(left: 10,right: 10,top: appSize.height*0.06),
                                child: MyButton(onPressed: (){

                                },
                                text: "Log Out",

                                ),
                              )

                              ],
                            )
                          ),






                        ],);
                      } else if (snapshot.hasError) {
                        return Center(child: const Icon(Icons.error_outline));
                      } else {
                        return Center(child: CircularProgressIndicator());
                      }
                    }),





              ],
            )
        ),
      ),
    );
  }
}
