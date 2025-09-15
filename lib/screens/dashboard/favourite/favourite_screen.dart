
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:salesafe/customWidgets/mytext.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:salesafe/screens/dashboard/detail_screen.dart';
import '../../../utills/constants.dart';


class FavouriteScreen extends StatefulWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  FavouriteScreen({Key? key,required this.scaffoldKey}) : super(key: key);

  @override
  _FavouriteScreenState createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  var value;
  DateTime? dateTime;
  String? formattedDate;
  String? displayDate;
  @override
  Widget build(BuildContext context) {
    var appSize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        title: Text(
          "Favourites",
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
      body: SafeArea(
        child: Container(
          child:

          FutureBuilder(
              future: firebaseFirestore.collection("posts").where("fav",arrayContainsAny: [firebaseAuth.currentUser!.uid])
                  .get(),
              builder: (BuildContext context,
                  AsyncSnapshot<QuerySnapshot> snapshot) {
                if (snapshot.hasData) {
                  return Container(
                    height: Get.height * 0.76,
                    width: Get.width,
                    child: GridView.builder(
                      gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 2,
                          childAspectRatio: 0.735,
                          crossAxisSpacing: 16
                        // Number of items in a row
                      ),
                      itemCount: snapshot.data!.docs.length,
                      // Total number of items
                      itemBuilder: (context, index) {
                        var ds1=snapshot.data!.docs[index];
                        var time = ds1.get("time");
                        dateTime = time.toDate();
                        formattedDate =
                            DateFormat('dd MMM yyyy').format(dateTime!);



                        return GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>ImageDetail(
                              location: ds1.get("city"),
                              email: ds1.get("email"),
                              imageLink: ds1.get("imageLink"),
                              title: ds1.get("title"),
                              desc: ds1.get("description"),
                              senderImage:ds1.get("senderImage"),
                              senderName:ds1.get("senderName"),
                              id:ds1.id,
                              senderId: ds1.get("userId"),
                              time: ds1.get("time"),
                              phoneNumber: ds1.get("senderPhone"),
                              price:ds1.get("price"),
                              categoryName: ds1.get("categoryName"),
                            )));
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              decoration: BoxDecoration(
                                // Change color as needed
                                borderRadius:
                                BorderRadius.circular(8),
                              ),
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: Get.height * 0.17,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.circular(8),
                                      image: DecorationImage(
                                          image: NetworkImage(ds1.get("imageLink"),),
                                          fit: BoxFit.fill),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Align(
                                    alignment: Alignment.topLeft,
                                    child: MyText(
                                      text: ds1.get("title"),
                                      fontWeight: FontWeight.w500,
                                      textcolor:
                                      Resource.colors.blackColor,
                                      fontSize: Get.width * 0.03,
                                      textAlign: TextAlign.left,
                                    ),
                                  ),

                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment
                                        .spaceBetween,
                                    children: [
                                      Flexible(
                                        child: MyText(
                                          text:ds1.get("city"),
                                          textcolor: Resource
                                              .colors.blackColor,
                                          fontSize:
                                          Get.width * 0.027,
                                          textAlign: TextAlign.left,
                                        ),
                                      ),
                                      MyText(
                                        text:
                                        formattedDate.toString(),
                                        textcolor: Resource
                                            .colors.blackColor,
                                        fontSize:
                                        Get.width * 0.027,
                                        textAlign: TextAlign.left,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 5,),
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment
                                        .spaceBetween,
                                    children: [
                                      MyText(
                                        text: "Rs ${ds1.get("price")}",
                                        fontWeight: FontWeight.w400,
                                        textcolor:
                                        Resource.colors.blackColor,
                                        fontSize: Get.width * 0.032,
                                        textAlign: TextAlign.left,
                                      ),


                                      Container(

                                          height: Get.height * 0.035,
                                          width: Get.width * 0.07,

                                          decoration: BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(7),
                                            color: Resource.colors.blackColor,
                                          ),
                                          child:ds1.get("fav").contains(firebaseAuth.currentUser!.uid)? InkWell(
                                            onTap: (){
                                              firebaseFirestore.collection("posts").doc(ds1.id).update({
                                                "isfav":false,
                                                "fav":FieldValue.arrayRemove([firebaseAuth.currentUser!.uid])
                                              });
                                              setState(() {

                                              });
                                            },
                                            child: Icon(
                                              Icons.favorite,
                                              color: Colors.red,
                                              size: Get.height * 0.02,
                                            ),
                                          ):InkWell(
                                            onTap: (){
                                              firebaseFirestore.collection("posts").doc(ds1.id).update({
                                                "isfav":true,
                                                "fav":FieldValue.arrayUnion([firebaseAuth.currentUser!.uid])
                                              });
                                              setState(() {
                                              });
                                            },
                                            child: Icon(
                                              Icons.favorite,
                                              color: Resource.colors.whiteColor,
                                              size: Get.height * 0.02,
                                            ),
                                          )),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Center(
                      child: Icon(Icons.error_outline));
                } else {
                  return Center(
                      child: CircularProgressIndicator());
                }
              }),
        )
      ),
    );
  }
}
