import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:salesafe/customWidgets/mytext.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:salesafe/utills/constants.dart';
import 'package:url_launcher/url_launcher.dart';


class OrdersScreen extends StatefulWidget {
  const OrdersScreen({Key? key}) : super(key: key);

  @override
  _OrdersScreenState createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {


  List<QueryDocumentSnapshot>? list;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      loadData();
    });
  }


  @override
  Widget build(BuildContext context) {
    var appSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Resource.colors.themeColor,
        title: Text(
          "My Orders",
          style: TextStyle(
              color: Colors.white,
              fontSize: appSize.width * 0.052,
              fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
        elevation: 0,
        leading: GestureDetector(
            onTap: (){
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back_ios,size: 20,color: Colors.white,)),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [



              //Orders List

              Container(
                height: appSize.height * 0.87,
                width: appSize.width,
                child: list != null && list!.isNotEmpty
                    ? ListView.builder(
                    itemCount: list!.length,
                    scrollDirection: Axis.vertical,
                    // shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return OrderWidget(
                        queryDocumentSnapshot: list![index],
                        callback: () {
                          // setState(() {
                          //   list?.removeAt(index);
                          // });
                          loadData();
                        },
                      );
                    })
                    : SizedBox.shrink(),
              ),
              SizedBox(
                height: appSize.height * 0.02,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void loadData() {
    FirebaseFirestore.instance
        .collection("orders")
        .where("userId",isEqualTo: senderId)
        .get()
        .then((value) {
      setState(() {
        list = value.docs;
      });
    });
  }
}

class OrderWidget extends StatefulWidget {
  OrderWidget(
      {Key? key, required this.queryDocumentSnapshot, required this.callback})
      : super(key: key);
  QueryDocumentSnapshot queryDocumentSnapshot;
  Function callback;

  @override
  State<OrderWidget> createState() => _OrderWidgetState();
}

class _OrderWidgetState extends State<OrderWidget> {
  Map<String, dynamic>? user;

  List<Widget> items = [];


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    FirebaseFirestore.instance
        .collection("users")
        .doc(widget.queryDocumentSnapshot['userId'])
        .get()
        .then((value) {
      setState(() {
        user = value.data();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    items.clear();
    var appSize = MediaQuery.of(context).size;
    List<dynamic> list = widget.queryDocumentSnapshot['orderData'];

    items.add(Padding(
      padding: EdgeInsets.only(bottom: appSize.height * 0.04),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundImage:
                NetworkImage(user == null ? "" : user!['imageLink']),
              ),
              SizedBox(
                width: appSize.width * 0.03,
              ),
              Text(
                user == null ? "" : user!['UserName'],
                style: TextStyle(
                    color: Colors.black,
                    fontSize: appSize.width * 0.05,
                    fontWeight: FontWeight.bold,
                    fontFamily: "Roboto"),
              ),
            ],
          ),

        ],
      ),
    ));

    for (var element in list) {

      items.add(Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            // Text(widget.queryDocumentSnapshot["productName"]),
            // SizedBox(
            //   width: appSize.width * 0.1,
            // ),
            Expanded(
              child: Text("Name: " + element["productName"].toString()),
            ),

            Expanded(
              child: Text("Item: " + element["productItem"].toString()),
            ),

            Expanded(
              child: Text("Rs: " + element["productPrice"].toString()),
            ),
          ],
        ),
      ));
    }
    items.add(SizedBox(height: 10,));
    items.add(Row(
      children: [






        Expanded(child: Text("Total : " + widget.queryDocumentSnapshot['total'].toString(),style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),)),


      ],
    ));

    items.add(SizedBox(
      height: appSize.height * 0.02,
    ));






    return Card(
        elevation: 5,
        child: Container(
          width: appSize.width * 0.9,
          decoration: BoxDecoration(color: Colors.white),
          child: Padding(
            padding: EdgeInsets.only(
                top: appSize.height * 0.02,
                left: appSize.width * 0.05,
                bottom: appSize.height * 0.04,
                right: appSize.width * 0.05),
            child: Column(
              children: [
                Column(
                  children: items,
                ),
                Align(
                  alignment: Alignment.topLeft,
                  child: MyText(
                    text:"Order Status is ${ widget.queryDocumentSnapshot['status']}.${widget.queryDocumentSnapshot['status']=="Accepted"?"You will recieve your order in next 2 working days":"${widget.queryDocumentSnapshot['status']=="pending"?"Please wait your order is  in process":"Try again later"}"}",
                    textcolor: Colors.black,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    String a='';
                    a=  "03060579020";
                    print(a);
                    launchPhoneCall(a);
                  },
                  child: Align(
                    alignment: Alignment.topRight,
                    child: MyText(
                      text: "Helpline",
                      textcolor: Resource.colors.themeColor,
                    ),
                  ),
                )

              ],
            ),
          ),
        ));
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
