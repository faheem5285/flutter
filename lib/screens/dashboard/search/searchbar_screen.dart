
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:salesafe/resources/resources.dart';

import '../../../utills/constants.dart';
import '../detail_screen.dart';

class SerachScreen extends StatefulWidget {
  const SerachScreen({Key? key}) : super(key: key);

  @override
  _SerachScreenState createState() => _SerachScreenState();
}

class _SerachScreenState extends State<SerachScreen> {
  var items = [];
  String? searchKey;
  TextEditingController searchController=TextEditingController();
 Stream<QuerySnapshot> streamQuery=firebaseFirestore.collection("posts").snapshots();
  @override
  Widget build(BuildContext context) {
    var appSize = MediaQuery.of(context).size;

    return Scaffold(

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Resource.colors.themeColor,
        leading: GestureDetector(
            onTap: (){
              Navigator.pop(context);

            },
            child: Icon(Icons.arrow_back_ios,color: Colors.white,)),

      ),
      body: Padding(
        padding:  EdgeInsets.only(top: appSize.height*0.02,left: appSize.width*0.05,),
        child: ListView(
          children: [
            Center(
              child: Container(
                height: appSize.height * 0.063,
                width: appSize.width * 0.9,
                margin: EdgeInsets.only(top: appSize.height * 0.004),
                color: Colors.white,
                child: TextFormField(
                  controller: searchController,
                  style: TextStyle(
                    fontFamily: 'Poppin',
                  ),
                  cursorColor: Colors.black,
                  textAlign: TextAlign.start,
                  textInputAction: TextInputAction.next,
                  onChanged: (v){
                    setState(() {
                   if(searchController.text.isNotEmpty){
                     searchKey = v;
                     streamQuery = firebaseFirestore.collection('posts')
                         .where('nameSearch',arrayContains: searchKey)
                         .snapshots();

                   }else{
                     searchController.clear();
                     streamQuery=firebaseFirestore.collection("posts").snapshots();
                   }

                    });
                  },
                  decoration: InputDecoration(
                  
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(18)),
                      borderSide: 
                      BorderSide(width: 1, color: Colors.grey),
                    ),
                    
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    contentPadding: EdgeInsets.fromLTRB(20, 15, 20, 15),
                    hintText: "Search",
                    hintStyle: TextStyle(
                      fontFamily: 'Poppin',
                    ),
                    prefixIcon: GestureDetector(
                        onTap: () {},
                        child:
                        Icon(Icons.search, color:Colors.grey)),
                  ),
                ),
              ),
            ),
            SizedBox(height: appSize.width*0.03,),
            SizedBox(
              height: appSize.height*0.78,
              width: appSize.width,
              child: StreamBuilder(
                  stream: streamQuery,
                  builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
                    if (snapshot.hasData) {
                      return snapshot.data!.size==0?Center(child: Text("No Post")): ListView.builder(
                          shrinkWrap: true,
                          itemCount: snapshot.data!.docs.length,
                          itemBuilder: (context,index){
                            var ds=snapshot.data!.docs[index];
                            return
                            Column(
                              children: [
                                InkWell(
                                  onTap:(){
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ImageDetail(
                                      location: ds.get("city"),
                                      email: ds.get("email"),
                                      imageLink: ds.get("imageLink"),
                                      title: ds.get("title"),
                                      desc: ds.get("description"),
                                      senderImage:ds.get("senderImage"),
                                      senderName:ds.get("senderName"),
                                      id:ds.id,
                                      senderId: ds.get("userId"),
                                      time: ds.get("time"),
                                      phoneNumber: ds.get("senderPhone"),
                                      price:ds.get("price"),
                                      categoryName: ds.get("categoryName"),

                                    )));


                                  },
                                  child: Container(
                                    height: appSize.height*0.1,
                                    width: appSize.width,
                                    decoration: BoxDecoration(

                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          height: appSize.height*0.08,
                                          width: appSize.width*0.2,
                                          decoration: BoxDecoration(
                                              color: Colors.black,
                                              borderRadius: BorderRadius.circular(12.0),
                                              image: DecorationImage(
                                                  image: NetworkImage(ds.get("imageLink")),fit: BoxFit.cover
                                              )
                                          ),
                                        ),

                                        Padding(
                                          padding:  EdgeInsets.only(top: appSize.height*0.013,left: appSize.width*0.01),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(height: appSize.height*0.005,),
                                              Text(
                                                ds.get("title"),
                                                style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500,fontSize:appSize.width*0.042 ),
                                              ),

                                              Text(
                                                ds.get("categoryName"),
                                                style: TextStyle(color: Colors.black, fontWeight: FontWeight.w900,fontSize:appSize.width*0.042 ),
                                              ),

                                              SizedBox(height: appSize.height*0.005,),



                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding:  EdgeInsets.only(right: appSize.width*0.05,),
                                  child: Divider(
                                    height: 1,
                                    thickness: 0.3,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            );});
                    } else if (snapshot.hasError) {
                      return Center(child: Icon(Icons.error_outline));
                    } else {
                      return Center(child: CircularProgressIndicator());
                    }
                  }),
            ),



          ],
        ),
      ),
    );
  }


}
