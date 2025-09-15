

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import 'package:form_field_validator/form_field_validator.dart';

import '../../customWidgets/customdialog.dart';
import '../../resources/resources.dart';
import '../../utills/constants.dart';


class feedback extends StatefulWidget {
  const feedback({Key? key}) : super(key: key);

  @override
  State<feedback> createState() => _feedbackState();
}

class _feedbackState extends State<feedback> {
  TextEditingController messageController=TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var appSize = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
backgroundColor: Resource.colors.themeColor,

        title:  Text("Feedback",style: TextStyle(color: Colors.black,
            fontSize: appSize.width*0.052,
            fontWeight: FontWeight.w800),),
        centerTitle: true,
        elevation: 0,
        leading:   GestureDetector(
            onTap: (){
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back_ios_outlined,color: Colors.black,size: 26,)),
      ),
      body: SafeArea(
        child: Form(
          key: formkey,
          child: Padding(
            padding:  EdgeInsets.only(left: appSize.width*0.05,right: appSize.width*0.05),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: appSize.height*0.25,),
                  RatingBar.builder(
                    initialRating: 3,
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: true,
                    itemCount: 5,
                    itemSize: 50,
                    itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                    itemBuilder: (context, _) => Icon(
                      Icons.star,
                      // size: 10,
                      color: Resource.colors.themeColor,
                    ),
                    onRatingUpdate: (rating) {
                      print(rating);
                    },
                  ),
                  SizedBox(height: appSize.height*0.02,),
                  Card(
                    elevation: 5,
                    child: Container(
                      child: TextFormField(
                        maxLines: 4,
                        controller: messageController,
                        validator: RequiredValidator(errorText: "Required"),

                        decoration: InputDecoration(
                          labelText: "Type Message here",
                          border: OutlineInputBorder(
                          ),
                        ),

                      ),
                    ),
                  ),
                  SizedBox(height: appSize.height*0.08,),
                  Container(

                    height: appSize.height*0.065,
                    width:appSize.width*0.9,
                    decoration: BoxDecoration(

                        borderRadius: BorderRadius.all(Radius.circular(7.0))
                    ),
                    child: MaterialButton(

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(7.0),
                        ),
                        child: Text('Send',style: TextStyle(color: Colors.black,fontSize: appSize.width*0.04),),
                        color: Resource.colors.themeColor,

                        onPressed: (){

                          if(formkey.currentState!.validate()){
                            Customdialog.showDialogBox(context);

                            firebaseFirestore.collection("feedback").add({
                              "message": messageController.text,
                              "senderId":senderId,


                            }).then((value){
                              Navigator.pop(context);



                            });
                          }

                        }

                    ),
                  ),

              ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


