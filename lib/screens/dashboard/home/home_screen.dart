
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:salesafe/customWidgets/mytext.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:salesafe/screens/dashboard/Chat/allUserScreen.dart';
import 'package:salesafe/services/location_manager.dart';
import '../../../customWidgets/drawer_page.dart';
import '../../../utills/constants.dart';
import '../detail_screen.dart';
import '../search/searchbar_screen.dart';
class HomeScreen extends StatefulWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  HomeScreen({Key? key,required this.scaffoldKey}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PageController pageController=PageController(initialPage: 0);
  int pageChanged=0;
  int selected =0;
var value;
  DateTime? dateTime;
  String? formattedDate;
  String? displayDate;
  Future<String> getLocation() async {
    try {
      // Get the user's current position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Retrieve city from the position
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

       city = placemarks.first.locality ?? 'Unknown';
       print(city);
      return city;
    } catch (e) {
      print('Error getting location: $e');
      return 'Unknown';
    }
  }
  @override
  void initState() {


    getLocation();
    // TODO: implement initState
    super.initState();
  }
String city="";
  List name=[
    "All",
    "Car Towing",
    "Fuel",
    "Towning",
    "Car Lock",
    "Engine",
    "First Aid",
    "Car Stuck",

  ] ;
  final permissionManager = PermissionManager();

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
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Resource.colors.themeColor,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
                onTap: () {
Get.to(SerachScreen());
                },
                child: Icon(Icons.search,color: Colors.white,size: 27,)),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
                onTap: () {
Get.to(AllUsersScreen());
                },
                child: Icon(Icons.chat_bubble_outline,color: Colors.white,size: 27,)),
          )
        ],
        leading: Builder(
          builder: (context) => Container(
            child: GestureDetector(
                onTap: () {
                  setState(() {});
                  widget.scaffoldKey.currentState!.openDrawer();
                },
                child: Icon(Icons.menu,color: Colors.white,size: 26,)),
          ),
        ),
      ),
      drawer: DrawerFile(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
          
                height: Get.height*0.07,
                width: Get.width,
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: name.length,
                    itemBuilder: (BuildContext context, int index) {
                      return GestureDetector(
                        onTap: () {
          
                        },
                        child:Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            buttons(name[index],index),
                            SizedBox(width: Get.width*0.02,)
          
          
          
          
          
                          ],
                        ),
          
          
                      );
                    }),
              ),
              SizedBox(height: Get.height*0.02,),
            selected==0?  Container(
              height:Get.height*0.7 ,
              child: StreamBuilder(
                    stream: firebaseFirestore.collection("posts").snapshots(),
                    builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
                      if (snapshot.hasData) {

                        return snapshot.data!.docs.length==0?Center(child: Text("No Data")):Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [

                            Container(
                              height: Get.height * 0.69,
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
                            ),


                            SizedBox(height: Get.height*0.01,),


                          ],
                        );
                      } else if (snapshot.hasError) {
                        return Center(child: Icon(Icons.error_outline));
                      } else {
                        return Center(child: CircularProgressIndicator());
                      }
                    }),
            ):
            StreamBuilder(
                stream: firebaseFirestore.collection("posts").where("categoryName", isEqualTo:value ).where("city", isEqualTo: city).snapshots(),
                builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
                  if (snapshot.hasData) {
          
                    return snapshot.data!.docs.length==0?Center(child: Text("No Data")):Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [

                        Container(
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
                        ),
          
          
                        SizedBox(height: Get.height*0.01,),
          
          
                      ],
                    );
                  } else if (snapshot.hasError) {
                    return Center(child: Icon(Icons.error_outline));
                  } else {
                    return Center(child: CircularProgressIndicator());
                  }
                })
            ],
          
          ),
        ),

      ),
    );
  }
  Widget buttons(String GText,int index){
    var Get=MediaQuery.of(context).size;


    return InkWell(
      onTap: (){

        setState(() {
          selected =index;

        });
        print("Selected Index: $index, Value: ${name[index]}");

        value=name[index];
        print(value);


      },
      child: Container(
          height: Get.height*0.05,
          padding: EdgeInsets.only(left: Get.width*0.04,right: Get.width*0.03),
          alignment: Alignment.center,

          decoration: BoxDecoration(
            color: selected==index?Colors.white:Resource.colors.themeColor,
            border: Border.all(color:selected==index?Resource.colors.themeColor:Resource.colors.themeColor, ),


            borderRadius: BorderRadius.circular(30.0),
          ),
          child: Text(GText,style: TextStyle(
              fontSize: 13,
              color: selected==index?Resource.colors.themeColor:Colors.white
          ),)
      ),
    );
  }

  Widget Space(double Width,double Height){
    var Get=MediaQuery.of(context).size;
    return SizedBox(
      height:Get.height*Height,
      width: Get.width*Width,
    );
  }

}
