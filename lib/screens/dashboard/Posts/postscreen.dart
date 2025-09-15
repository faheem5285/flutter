import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salesafe/customWidgets/drawer_page.dart';
import 'package:salesafe/screens/dashboard/Posts/updatepost_screen.dart';

import '../../../resources/resources.dart';
import '../../../utills/constants.dart';



class PostScreen extends StatefulWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  PostScreen({Key? key,required this.scaffoldKey}) : super(key: key);

  @override
  _PostScreenState createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  @override
  Widget build(BuildContext context) {
    var appSize = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Resource.colors.themeColor,
        title: Text(
          "My Posts",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w400, fontSize: appSize.width * 0.055),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        leading: GestureDetector(
            onTap: () {
              setState(() {});
              widget.scaffoldKey.currentState!.openDrawer();
            },
            child: Icon(
              Icons.menu,
              color: Colors.white,
              size: 28,
            )),
      ),
      drawer: DrawerFile(),

      body: StreamBuilder(
          stream: firebaseFirestore.collection("posts").where("userId",isEqualTo: firebaseAuth.currentUser!.uid).snapshots(),
          builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
            if (snapshot.hasData) {
              return snapshot.data!.size == 0
                  ? Center(child: Text("No Posts"))
                  : Container(
                margin: EdgeInsets.only(
                    left: appSize.width * 0.05, right: appSize.width * 0.05, top: appSize.height * 0.02),
                height: appSize.height * 0.8,
                width: appSize.width,
                child: GridView.builder(
                  physics: ScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: snapshot.data!.docs.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, mainAxisSpacing: 20, crossAxisSpacing: 20, childAspectRatio: 0.85),
                  itemBuilder: (context, index) {
                    //All data get
                    var ds = snapshot.data!.docs[index];
                    return GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: appSize.height * 0.13,
                        width: appSize.width * 0.45,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(7),
                            image: DecorationImage(image: NetworkImage(ds.get("imageLink")), fit: BoxFit.cover)),
                        child: Stack(
                          children: [
                            Container(
                              height: appSize.height,
                              width: appSize.width,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(.40),
                                borderRadius: BorderRadius.circular(7),
                              ),
                              child: Container(
                                alignment: Alignment.center,
                                width: Get.width*0.35,
                              
                                child: Text(ds.get("title"),
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w900,
                                        fontSize: appSize.width * 0.045,

                                    ),
                                textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: appSize.width * 0.23,top: appSize.height*0.01),
                              child: Align(
                                  alignment: Alignment.topRight,
                                  child: Row(
                                    children: [
                                      GestureDetector(
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) => UpdatePostScreen(
                                                    productName: ds.get("title"),
                                                    productDescription:ds.get("description"),
image: ds.get("imageLink"),
                                                    productPrice:ds.get("price"),
                                                    id: ds.id,

                                                  )),
                                            );
                                          },
                                          child: Container(

                                              height: appSize.height*0.04,
                                              width: appSize.width*0.08,
                                              decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.circular(7.0)
                                              ),

                                              alignment: Alignment.center,
                                              child: Icon(Icons.edit,size: 20,color: Colors.black,))),
                                      SizedBox(
                                        width: appSize.width * 0.02,
                                      ),
                                      GestureDetector(
                                        onTap: () async {
                                          await firebaseFirestore
                                              .collection("posts")
                                              .doc(ds.id)
                                              .delete();
                                        },
                                        child: Container(
                                            height: appSize.height*0.04,
                                            width: appSize.width*0.08,
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(7.0)
                                            ),

                                            alignment: Alignment.center,
                                            child: Icon(Icons.delete,size: 30,color: Colors.red,)),
                                      ),
                                    ],
                                  )),
                            )
                          ],
                        ),
                      ),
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
    );
  }
}
