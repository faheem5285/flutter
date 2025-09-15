
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:salesafe/customWidgets/customdialog.dart';
import 'package:salesafe/customWidgets/mybutton.dart';
import 'package:salesafe/customWidgets/mytextfield.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:salesafe/utills/constants.dart';


class AddSlipScreen extends StatefulWidget {

  AddSlipScreen({Key? key,}) : super(key: key);

  @override
  _AddSlipScreenState createState() => _AddSlipScreenState();
}

class _AddSlipScreenState extends State<AddSlipScreen> {

  final ImagePicker _picker = ImagePicker();

  final formKey = GlobalKey<FormState>();



  TextEditingController accountController = TextEditingController();
  TextEditingController descController = TextEditingController();

  // List of items in our dropdown menu

  String? wallet;
  String? userId;
  TextEditingController amountController = TextEditingController();

  Map<String, dynamic>? user;

  List<String> passportSelection = ["EasyPaisa", "Jazzcash","UBL","HBL","Meezan Bank"];
  String? selectedPassport;
  @override
  Widget build(BuildContext context) {
    var appSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Resource.colors.whiteColor,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Resource.colors.themeColor,
        title: Text(
          "Send Money",
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w400,
              fontSize: appSize.width * 0.045),
        ),
        iconTheme: IconThemeData(color: Colors.black),
        leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);

            },
            child: Icon(
              Icons.arrow_back_ios,
              color: Resource.colors.whiteColor,
              size: 26,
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



                SizedBox(height: 20,),
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: appSize.width * 0.03,
                      vertical: 8),
                  margin: EdgeInsets.symmetric(
                    horizontal: appSize.width * 0.01,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: Colors.grey
                            .withOpacity(.40)),
                    boxShadow: const [
                      BoxShadow(
                          color: Colors.black12,
                          spreadRadius: 0.1,
                          blurRadius: 2)
                    ],
                    borderRadius:
                    BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  width: appSize.width,
                  child: DropdownButton<String>(
                    underline: const SizedBox(),
                    icon: const Icon(
                        Icons.keyboard_arrow_down),
                    iconSize: 24,
                    isExpanded: true,
                    hint: const Text(
                        "Please select bank"),
                    onChanged: (value) {
                      setState(() {
                        selectedPassport = value;

                      });
                    },
                    value: selectedPassport,
                    items: passportSelection
                        .map((item) =>
                        DropdownMenuItem<String>(
                          value: item,
                          child: Text(
                            item
                                .toString(),
                            maxLines: 2,
                            style:
                            const TextStyle(
                              color: Colors.black,
                            ),
                          ),
                        ))
                        .toList(),
                  ),
                ),

                SizedBox(
                  height: appSize.height * 0.025,
                ),
                MyTextField(
                  validator:
                  RequiredValidator(errorText: "Please enter account number"),
                  controller: accountController,
                  hintText: "Please enter account number",
                  show: false,
                  textInputType: TextInputType.number,

                ),

                SizedBox(
                  height: appSize.height * 0.025,
                ),
                MyTextField(
                  validator:
                  RequiredValidator(errorText: "Please enter amount"),
                  controller: amountController,
                  hintText: "Amount",
                  show: false,
                  textInputType: TextInputType.number,
                ),

                SizedBox(
                  height: appSize.height * 0.025,
                ),
                TextFormField(
                  controller: descController,
                  keyboardType: TextInputType.text,
                  validator: MultiValidator([
                    RequiredValidator(errorText: " Required"),
                  ]),
                  maxLines: 2,


                  style: TextStyle(
                    color: Colors.black,
                    fontSize: appSize.height * 0.018,
                  ),

                  //     controller: _email,
                  decoration: InputDecoration(
                    hintText: 'Reference',
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontSize: appSize.height * 0.018,
                    ),
                    errorStyle: TextStyle(
                      fontSize:
                      9.0, // Set the desired font size for the validation text
                      height:
                      1.1, // Set the desired line height for the validation text
                      color: Colors
                          .red, // Set the desired color for the validation text
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: Resource.colors.blackColor, width: 1.1),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Resource.colors.blackColor, width: 1.1),
                        borderRadius: BorderRadius.circular(10.0)),
                    focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black, width: 1.1),
                        borderRadius: BorderRadius.circular(10.0)),
                  ),
                ),


                SizedBox(
                  height: appSize.height * 0.06,
                ),
                MyButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      validateAndSubmit();
                    }
                  },

                  text: "Send",

                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  void validateAndSubmit() {
    if (wallet == null) {
      // Handle case when wallet value is not available
      print("Wallet value is not available");
      return;
    }

    if (amountController.text.isEmpty) {
      Customdialog().showInSnackBar("Please enter an amount", context);
      return;
    }

    double enteredAmount = double.parse(amountController.text);
    double walletAmount = double.parse(wallet!);



    if (enteredAmount > walletAmount) {
      Customdialog.showBox(context, "Your Balance is low. Please recharge it first");

    } else {

      Customdialog.showDialogBox(context);
      var newAmount=walletAmount-enteredAmount;
      DateTime currentTime = DateTime.now();
      FirebaseFirestore.instance.collection("payment").add({
        "amount":amountController.text.trim(),
        "accountNo":accountController.text.trim(),
        "accountType":selectedPassport,
        "userId":firebaseAuth.currentUser!.uid,
        "description":descController.text.trim(),
        "purpose":"Sender",
        "time":currentTime
      }).then((value) async => {
        Navigator.pop(context),


        await firebaseFirestore
            .collection("users")
            .doc(userId)
            .update({
          "wallet": newAmount,

        }),

        Customdialog.showBox(context, "Payment Successfully Sent"),



        descController.clear(),
     passportSelection.clear(),
        accountController.clear(),
        amountController.clear()
      });
    }
  }
}
