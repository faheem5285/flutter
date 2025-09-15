import 'dart:io';
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:salesafe/services/location_manager.dart';
import 'package:uuid/uuid.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import '../../../customWidgets/customdialog.dart';
import '../../../customWidgets/mytextfield.dart';
import '../../../resources/resources.dart';
import '../../../utills/constants.dart';

class NewPostScreen extends StatefulWidget {
  const NewPostScreen({Key? key}) : super(key: key);

  @override
  _NewPostScreenState createState() => _NewPostScreenState();
}

class _NewPostScreenState extends State<NewPostScreen> {
  File? imageUrl;
  String? imageLink;
  final ImagePicker _picker = ImagePicker();

  void getImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    setState(() {
      imageUrl = File(image!.path);
    });
  }

  final formKey = GlobalKey<FormState>();
  TextEditingController nameCon = TextEditingController();
  TextEditingController desCon = TextEditingController();
  TextEditingController priceCon = TextEditingController();
  String dropdownvalue = "Car Towing";

  // List of items in our dropdown menu
  var items = [
    "Car Towing",
    "Fuel",
    "Towning",
    "Car Lock",
    "Engine",
    "First Aid",
    "Car Stuck",
  ];
  String? userName;
  String? userImage;
  String? phoneNumber;
  String? email;

  void initState() {
    firebaseFirestore
        .collection("users")
        .doc(firebaseAuth.currentUser!.uid)
        .get()
        .then((value) {
      userName = value.get("UserName");
      userImage = value.get("imageLink");
      phoneNumber = value.get("phoneNumber");
      email = value.get("Email");
    });
    fetchPermissions();
    super.initState();
  }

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
    var appSize = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Resource.colors.themeColor,
        title: Text(
          "Add New Post",
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w400,
              fontSize: appSize.width * 0.055),
        ),
        iconTheme: IconThemeData(color: Colors.black),
        leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
              size: 28,
            )),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
              top: appSize.height * 0.04,
              left: appSize.width * 0.05,
              right: appSize.width * 0.05),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                InkWell(
                  onTap: getImage,
                  child: Container(
                    height: appSize.height * 0.25,
                    width: appSize.width * 0.9,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: imageUrl == null
                        ? Icon(
                            Icons.upload_sharp,
                            color: Colors.grey,
                            size: 70,
                          )
                        : Image.file(imageUrl!),
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                Container(
                  alignment: Alignment.center,
                  height: appSize.height * 0.069,
                  width: appSize.width,
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: Resource.colors.themeColor, width: 1.5),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton(
                      isExpanded: true,
                      value: dropdownvalue,
                      icon: const Icon(Icons.keyboard_arrow_down,
                          color: Colors.grey),
                      items: items
                          .map((item) => DropdownMenuItem(
                                value: item.toString(),
                                child: Text(
                                  item.toString(),
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                ),
                              ))
                          .toList(),
                      onChanged: (newValue) {
                        setState(() {
                          dropdownvalue = newValue.toString();
                          print(dropdownvalue);
                        });
                      },
                    ),
                  ),
                ),
                SizedBox(height: appSize.height * 0.04),
                MyTextField(
                  show: false,
                  controller: nameCon,
                  validator: RequiredValidator(errorText: "Title Required"),
                  hintText: "Title",
                ),
                SizedBox(
                  height: appSize.height * 0.022,
                ),
                MyTextField(
                  show: false,
                  controller: priceCon,
                  textInputType: TextInputType.phone,
                  validator: RequiredValidator(errorText: "Price Required"),
                  hintText: "Price",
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
                    await fetchPermissions();
                    bool permissionsGranted =
                        await permissionManager.checkPermissions();
               if(formKey.currentState!.validate()){
                 Customdialog.showDialogBox(context);
                 await uploadImageToFirebase().then((value) async {
                   Position position = await Geolocator.getCurrentPosition(
                     desiredAccuracy: LocationAccuracy.high,
                   );

                   // Retrieve city and country from the position
                   List<Placemark> placemarks =
                   await placemarkFromCoordinates(
                     position.latitude,
                     position.longitude,
                   );

                   String city = placemarks.first.locality ?? 'Unknown';
                   firebaseFirestore.collection("posts").add({
                     "imageLink": imageLink,
                     "title": nameCon.text,
                     "description": desCon.text,
                     "categoryName": dropdownvalue,
                     "nameSearch": searchName(nameCon.text.toLowerCase()),
                     "senderName": userName.toString(),
                     "senderImage": userImage,
                     "senderPhone": phoneNumber.toString(),
                     "time": DateTime.now(),
                     "price": priceCon.text,
                     "isfav": false,
                     "fav": [],
                     "city": city,
                     "email": email.toString(),
                     "userId": firebaseAuth.currentUser!.uid,
                     "reviews": [],
                   });
                 }).then((value) {
                   Navigator.pop(context);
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

  Future uploadImageToFirebase() async {
    File fileName = imageUrl!;
    var uuid = Uuid();
    firebase_storage.Reference firebaseStorageRef = firebase_storage
        .FirebaseStorage.instance
        .ref()
        .child('upload_category/images+${uuid.v4()}');
    firebase_storage.UploadTask uploadTask =
        firebaseStorageRef.putFile(fileName);
    firebase_storage.TaskSnapshot taskSnapshot =
        await uploadTask.whenComplete(() async {
      print(fileName);
      String img = await uploadTask.snapshot.ref.getDownloadURL();

      setState(() {
        imageLink = img;
      });
    });
  }

  searchName(String name) {
    List<String> caseSearchList = [];
    String temp = "";
    for (int i = 0; i < name.length; i++) {
      temp = temp + name[i].toLowerCase();
      caseSearchList.add(temp);
    }
    return caseSearchList;
  }
}
