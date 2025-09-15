import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:salesafe/customWidgets/mytext.dart';
import 'package:salesafe/customWidgets/mytextfield.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:salesafe/utills/constants.dart';
class AddNewArticle extends StatefulWidget {
  const AddNewArticle({super.key});

  @override
  State<AddNewArticle> createState() => _AddNewArticleState();
}

class _AddNewArticleState extends State<AddNewArticle> {
  TextEditingController nameCon = TextEditingController();
  TextEditingController desCon = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var appSize=MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Resource.colors.whiteColor,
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
          text: "New Article",


          textcolor: Resource.colors.blackColor,
          fontSize: appSize.width*0.042,
          textAlign: TextAlign.left,
        ),
      ),
      body:  SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.only(left: appSize.width*0.035,right: appSize.width*0.035,top: appSize.height*0.012,bottom: appSize.height*0.012),
          child: Form(
            key: formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: appSize.height * 0.022,
                ),
                MyTextField(
                  show: false,
                  controller: nameCon,
                  textInputType: TextInputType.name,
                  validator: RequiredValidator(errorText: "Title Required"),
                  hintText: "Title",
                ),
                SizedBox(
                  height: appSize.height * 0.022,
                ),
                TextFormField(
                  controller: desCon,
                  keyboardType: TextInputType.text,
                  validator: MultiValidator([
                    RequiredValidator(errorText: "Description required"),
                  ]),
                  maxLines: 5,
                  maxLength: 500,

                  style: TextStyle(
                    color: Colors.black,
                    fontSize: appSize.height * 0.018,
                  ),

                  //     controller: _email,
                  decoration: InputDecoration(
                    hintText: 'Description',
                    fillColor: const Color(0XFFEFF2F1),
                    filled: true,
                    hintStyle: TextStyle(color: Colors.black.withOpacity(.70)),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: Color(0XFFEFF2F1).withOpacity(.20),
                          width: 0.5),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Color(0XFFEFF2F1).withOpacity(.40),
                            width: 1),
                        borderRadius: BorderRadius.circular(10.0)),
                    focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Resource.colors.blueColor, width: 1),
                        borderRadius: BorderRadius.circular(10.0)),
                  ),
                ),
                InkWell(
                  onTap: () async {
                    if (formKey.currentState!.validate()) {
                      firebaseFirestore.collection("article").add({

                        "title": nameCon.text,
                        "description": desCon.text,
                        "time": DateTime.now(),


                      }).then((value) {
                        Navigator.pop(context);
                      });
                    }

                  },
                  child: Container(
                    margin: EdgeInsets.only(top: appSize.height * 0.05),
                    height: appSize.height * 0.07,
                    width: appSize.width * 0.88,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Resource.colors.themeColor,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      "UPLOAD",
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: appSize.width * 0.045),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

    );
  }
}
