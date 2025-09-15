
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:salesafe/resources/resources.dart';
import '../../../customWidgets/customdialog.dart';
import '../../../customWidgets/mytextfield.dart';
import '../../../utills/constants.dart';



class UpdatePostScreen extends StatefulWidget {
  String productName;
  String id;
  String productDescription;
  String image;
  String productPrice;

  UpdatePostScreen({Key? key, required this.productName, required this.id,required this.productDescription,required this.image,required this.productPrice}) : super(key: key);

  @override
  _UpdatePostScreenState createState() => _UpdatePostScreenState();
}

class _UpdatePostScreenState extends State<UpdatePostScreen> {
  TextEditingController? titleController;
  TextEditingController? descController;
  TextEditingController? priceController;

  final GlobalKey<FormState>key=GlobalKey<FormState>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    titleController = widget.productName.isNotEmpty
        ? TextEditingController(text: widget.productName)
        : TextEditingController();

    descController = widget.productDescription.isNotEmpty
        ? TextEditingController(text: widget.productDescription)
        : TextEditingController();
    priceController = widget.productPrice.isNotEmpty
        ? TextEditingController(text: widget.productPrice)
        : TextEditingController();

  }



  @override
  Widget build(BuildContext context) {
    var appSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Resource.colors.themeColor,
        leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            )),
        title: Text(
          "Update Post",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Form(
            key: key,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  
                  SizedBox(height: appSize.height * 0.08),
                  MyTextField(
                    show: false,
                    controller: titleController,
                    validator: RequiredValidator(errorText: "Title Required"),
                    hintText: "Title",

                  ),

                  SizedBox(height: appSize.height*0.022,),
                  MyTextField(
                    show: false,
                    controller: priceController,
                    validator: RequiredValidator(errorText: "Price Required"),
                    hintText: "Title",

                  ),

                  SizedBox(height: appSize.height*0.022,),
                  TextFormField(
                    controller: descController,
                    keyboardType: TextInputType.text,

                    validator: MultiValidator([
                      RequiredValidator(errorText: "Description required"),
                    ]),
                    maxLines: 7,
                    maxLength: 500,


                    style:  TextStyle(
                      color:Colors.black,
                      fontSize: appSize.height*0.018,),

                    //     controller: _email,
                    decoration: InputDecoration(
                      hintText: 'Description',
                      fillColor: const Color(0XFFEFF2F1),
                      filled: true,
                      hintStyle: TextStyle(color: Colors.black.withOpacity(.70)),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Color(0XFFEFF2F1).withOpacity(.20), width: 0.5),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: Color(0XFFEFF2F1).withOpacity(.40), width: 1),
                          borderRadius: BorderRadius.circular(10.0)),
                      focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Resource.colors.blueColor, width: 1),
                          borderRadius: BorderRadius.circular(10.0)),

                    ),




                  ),
                  InkWell(
                    onTap: () async {
                      if (key.currentState!.validate()) {
                        Customdialog.showDialogBox(context);

                         // Await the upload
                        await firebaseFirestore.collection("posts").doc(widget.id).update({
                          "title": titleController?.text,
                          "description":descController?.text,
                          "price":priceController?.text


                        });
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text("Post updated successfully"),
                        ));
                        Navigator.pop(context);
                        Navigator.pop(context);
                      }



                    },
                    child: Container(
                      margin: EdgeInsets.only(top: appSize.height * 0.06),
                      height: appSize.height * 0.07,
                      width: appSize.width * 0.92,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Resource.colors.themeColor,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        "UPDATE",
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: appSize.width * 0.045),
                      ),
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
