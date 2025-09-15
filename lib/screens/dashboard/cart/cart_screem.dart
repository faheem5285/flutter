import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:salesafe/customWidgets/customdialog.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:salesafe/screens/congratulation_screen.dart';
import 'package:salesafe/services/dio.dart';
import 'package:salesafe/utills/constants.dart';




class CartScreen extends StatefulWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {

  int totalPrice = 0;

  @override
  Widget build(BuildContext context) {
    var appSize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Resource.colors.themeColor,
        title: Text(
          "Sale Safe",
          style: TextStyle(color: Colors.white, fontSize: appSize.width * 0.052, fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
        elevation: 0,
        actions: [
          SizedBox(
            width: appSize.width * 0.015,
          ),
          SizedBox(
            width: appSize.width * 0.02,
          ),

        ],
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back_ios_outlined,
            color: Colors.white,
            size: 27,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: StreamBuilder(
            stream: firebaseFirestore
                .collection("cart").where("userId",isEqualTo: FirebaseAuth.instance.currentUser!.uid).where("isOrder",isEqualTo: false)

                .snapshots(),
            builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
              var data = snapshot.data!.docs;
              totalPrice = 0;
              for (int i = 0; i < data.length; i++) {
                print(data[i]['productTotalPrice']);
                totalPrice += int.parse(data[i]['productTotalPrice'].toString());
              }
              return Column(
                children: [
                  Container(
                    height: appSize.height * 0.08,
                    width: appSize.width,
                    color: Resource.colors.themeColor,
                    child: Padding(
                      padding: EdgeInsets.only(left: appSize.width * 0.05, right: appSize.width * 0.05),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'My Cart',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: appSize.width * 0.06,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Roboto"),
                          ),

                         Row(children: [
                           Text(
                             'Total Payable ',
                             style: TextStyle(
                               color: Colors.white,
                               fontSize: appSize.width * 0.045,
                             ),
                           ),
                           Text(
                             totalPrice.toString(),
                             style: TextStyle(
                               color: Colors.white,
                               fontSize: appSize.width * 0.042,
                               fontWeight: FontWeight.bold,
                             ),
                           ),
                         ],)
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 15,),

                  Container(
                    height: appSize.height * 0.64,
                    width: appSize.width,
                    child: ListView.builder(
                        itemCount: data.length,
                        itemBuilder: (BuildContext context, int index) {
                          var ds = snapshot.data!.docs[index];
                          //  totalPrice += totalPrice + int.parse(data[index]['productTotalPrice']);
                          return Column(
                            children: [
                              SizedBox(
                                height: appSize.height * 0.04,
                              ),
                              Container(
                                height: appSize.height * 0.19,
                                width: appSize.width * 0.9,
                                decoration:
                                    BoxDecoration(color: Color(0xffEEE5D8), borderRadius: BorderRadius.circular(20.0)),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(top: appSize.height * 0.02, left: appSize.width * 0.04),
                                      child: Column(
                                        children: [
                                          CircleAvatar(
                                            radius: 50,
                                            backgroundImage: NetworkImage(data[index]['productImage']),
                                          ),
                                          SizedBox(
                                            height: appSize.height * 0.01,
                                          ),
                                          Text(
                                            data[index]['productName'],
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: appSize.width * 0.045,
                                                fontWeight: FontWeight.w500,
                                                fontFamily: "Roboto"),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(left: appSize.width * 0.08),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            height: appSize.height * 0.01,
                                          ),
                                          Text(
                                            'Delivery time:15 mins',
                                            style: TextStyle(
                                                color: Colors.grey,
                                                fontSize: appSize.width * 0.042,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "Roboto"),
                                          ),
                                          SizedBox(
                                            height: appSize.height * 0.01,
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                               "Total Item:   ",
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: appSize.width * 0.045,
                                                    fontFamily: "Roboto"),
                                              ),
                                              Text(
                                                data[index]['productItem'].toString(),
                                                style: TextStyle(
                                                    color: Colors.grey,
                                                    fontSize: appSize.width * 0.045,
                                                    fontFamily: "Roboto"),
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            height: appSize.height * 0.01,
                                          ),
                                          Text(
                                            data[index]['productTotalPrice'].toString(),
                                            style: TextStyle(

                                                color: Colors.black,
                                                fontSize: appSize.width * 0.045,
                                                fontFamily: "Roboto",
                                                fontWeight: FontWeight.bold),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsets.only(top: appSize.height * 0.01, left: appSize.width * 0.4),
                                            child: GestureDetector(
                                              onTap: () async {
                                                firebaseFirestore
                                                    .collection("cart")
                                                    .doc(ds.id)
                                                    .delete();
                                                totalPrice=0;
                                              },
                                              child: Icon(
                                                Icons.delete_outline,
                                                color: Resource.colors.themeColor,
                                                size: 35,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        }),

                  ),

                  SizedBox(
                    height: appSize.height * 0.03,
                  ),
                  Container(

                    margin: EdgeInsets.only(left: appSize.width * 0.46),
                    height: appSize.height * 0.065,
                    width: appSize.width * 0.4,
                    decoration: BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(7.0))),
                    child:  MaterialButton(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(7.0),
                        ),
                        child: Text(
                          'CheckOut',
                          style: TextStyle(color: Colors.white, fontSize: appSize.width * 0.04),
                        ),
                        color: Resource.colors.themeColor,
                        onPressed: () async {
                          Customdialog.showDialogBox(context);
                          List orderData = [];
                          for (int i = 0; i < data.length; i++) {
                            firebaseFirestore
                                .collection("cart").doc(data[i].id).update(
                                {"isOrder": true});
                            var d = data[i];
                            // d.data()
                            Map<String, dynamic> map = {
                              "productCategory": d['productCategory'],
                              "productId": d['productId'],
                              "productImage": d['productImage'],
                              "productItem": d['productItem'],
                              "productName": d['productName'],
                              "productPrice": d['productPrice'],
                              "productTotalPrice": d['productTotalPrice'],
                              "userId": d['userId'],
                            };
                            orderData.add(map);
                            // .doc(data[i].id).set(map);
                            firebaseFirestore
                                .collection("cart").doc(data[i].id).delete();
                          }

                          String orderId = firebaseFirestore
                              .collection("orders")
                              .doc()
                              .id;
                          Map<String, dynamic> order = {

                            "total": totalPrice,
                            'items': data.length,
                            'userId': FirebaseAuth.instance.currentUser!.uid,
                            'orderData': orderData,
                            'status': "pending",
                          };
                          Customdialog.closeDialog(context);
                          Connection().send("New Order", "Order placed by user total :$totalPrice", "admin");
                          firebaseFirestore.collection("orders")
                              .doc(orderId)
                              .set(order);


                          Fluttertoast.showToast(
                              msg: "Order placed wait for approval",
                              toastLength: Toast.LENGTH_SHORT,
                              gravity: ToastGravity.CENTER,
                              timeInSecForIosWeb: 1,
                              backgroundColor: Resource.colors.themeColor,
                              textColor: Colors.white,
                              fontSize: 16.0);
                          Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => CongratulationScreen(

                                  )),
                                  (route) => false);
                        }
    )







    )

                ],
              );
            }),
      ),
    );
  }

}
