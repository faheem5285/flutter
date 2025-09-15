import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:salesafe/resources/resources.dart';
import '../../../customWidgets/customdialog.dart';
import '../../../customWidgets/mytextfield.dart';
import '../../../utills/validator.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:uuid/uuid.dart';

class UserUpdateScreen extends StatefulWidget {
  String username;
  String id;
  String image;
  String phone;

  UserUpdateScreen({Key? key,required this.id,required this.username,required this.image,required this.phone}) : super(key: key);

  @override
  State<UserUpdateScreen> createState() => _UserUpdateScreenState();
}

class _UserUpdateScreenState extends State<UserUpdateScreen> {
  final GlobalKey<FormState>key=GlobalKey<FormState>();
  TextEditingController nameController=TextEditingController();
  TextEditingController numController=TextEditingController();

  void initState() {
    // TODO: implement initState
    super.initState();
    nameController = widget.username.isNotEmpty
        ? TextEditingController(text: widget.username)
        : TextEditingController();
    numController = widget.phone.isNotEmpty
        ? TextEditingController(text: widget.phone)
        : TextEditingController();

  }

  File? imageUrl;
  String? imageLink;

  final ImagePicker _picker = ImagePicker();
  void addImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    setState(() {
      imageUrl = File(image!.path);
    });
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var appSize=MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor:Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Resource.colors.themeColor,
        leading: GestureDetector(
            onTap: (){
              Navigator.pop(context);

            },
            child: Icon(Icons.arrow_back_ios,color: Colors.white)),
        title: Text("User Update",style: TextStyle(
          color: Colors.white,



        ),),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: appSize.height * 0.06),
                  InkWell(
                    onTap: addImage,
                    child: Container(
                      height: Get.height*0.14,
                      width: Get.width*.28,
                      decoration:BoxDecoration(
              
                          color: Color(0xffF5F5F4),
              
                          shape: BoxShape.circle) ,
                      child:imageUrl==null? CircleAvatar(backgroundImage: NetworkImage(widget.image),):
                      Container(
                        height: Get.height*0.14,
                        width: Get.width*.28,
                        decoration:BoxDecoration(
                            image: DecorationImage(image: FileImage(imageUrl!),fit: BoxFit.fill),
                            color: Color(0xffF5F5F4),
              
                            shape: BoxShape.circle) ,),
                    ),
                  ),
                  SizedBox(height: appSize.height * 0.04),
                  MyTextField(
                    validator: FieldValidator.validateUsername,
                    controller: nameController,
                    hintText: "Username", show: false, textInputType: TextInputType.name,
                  ),
                  SizedBox(height: appSize.height * 0.02),
                  MyTextField(
                    validator: FieldValidator.validatePhoneNumber,
                    controller: numController,
                    hintText: "Phone Number", show: false, textInputType: TextInputType.phone,
                  ),
              
              
                  InkWell(
                    onTap: () async {
                      {
                        if (imageUrl == null) {
                          Customdialog().showInSnackBar("Please add image", context);
                        }
                        else {

                          if (_formKey.currentState!.validate()) {
                            Customdialog.showDialogBox(context);

                            await uploadImageToFirebase(); // Await the upload
                            await FirebaseFirestore.instance.collection("users").doc(widget.id).update({
                              "UserName": nameController.text,
                              "imageLink": imageLink??widget.image,
                              "phoneNumber":numController.text
                            });
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text("Profile updated successfully"),
                            ));
                            Navigator.pop(context);
                            Navigator.pop(context);
                          }
                        }
                      }
              
              
              
              
              
                    },
                    child: Container(
                      margin: EdgeInsets.only(top: appSize.height * 0.04),
                      height: appSize.height * 0.07,
                      width: appSize.width * 0.92,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Resource.colors.themeColor,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        "Save",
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
  Future uploadImageToFirebase() async {
    File? fileName = imageUrl;
    var uuid = Uuid();
    firebase_storage.Reference firebaseStorageRef = firebase_storage
        .FirebaseStorage.instance
        .ref()
        .child('cetagory/images+${uuid.v4()}');
    firebase_storage.UploadTask uploadTask =
    firebaseStorageRef.putFile(fileName!);
    firebase_storage.TaskSnapshot taskSnapshot =
    await uploadTask.whenComplete(() async {
      print(fileName);
      String img = await uploadTask.snapshot.ref.getDownloadURL();
      setState(() {
        imageLink = img;
      });
    });
  }
}
