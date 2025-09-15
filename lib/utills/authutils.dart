
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:salesafe/screens/bottombar/bottombarscreen.dart';

import '../customWidgets/customdialog.dart';
import 'constants.dart';



class AuthUtils{

  registerUser(
      String imageLink,
      String name,
      String email,
      String phoneNo,

      String password,
      BuildContext context
      )async{
    try{
      await firebaseAuth.createUserWithEmailAndPassword(email: email, password: password).then((value) {

//         })
     FirebaseFirestore.instance.collection("users").doc(firebaseAuth.currentUser!.uid).set(
        {
          'UserName':name,
          'Email':email,
          'imageLink':imageLink,
          "phoneNumber":phoneNo,

        }
      )
            .then((value) {
          Customdialog().showInSnackBar("Logged in", context);
          Customdialog.closeDialog(context);
          Navigator.pushAndRemoveUntil(
              context, MaterialPageRoute(builder: (_) => BottombarScreen()), (
              route) => false);

        });
      }  ).catchError((onError){
        throw onError;
        Navigator.pop(context);
        Customdialog.showBox(context,onError);

      });
    }on FirebaseAuthException catch(e){
      Navigator.pop(context);

      Customdialog.showBox(context,e.toString());


    }
  }

  loginUser(
      String email,
      String password,
      BuildContext context,
      )async{
    try{
      Customdialog.showDialogBox(context);
      await firebaseAuth.signInWithEmailAndPassword(email: email, password: password).then((value) {
        Customdialog().showInSnackBar("Logged in", context);
        Customdialog.closeDialog(context);
        Navigator.pushAndRemoveUntil(
            context, MaterialPageRoute(builder: (_) =>BottombarScreen()), (
            route) => false);

      }  ).catchError((onError){
        throw onError;
      });
    }
    catch(e){
      Navigator.pop(context);
      Customdialog.showBox(context,"Invalid username or password");
    }
  }
  resetPassword(String email,BuildContext context)async{
    try{
      await    firebaseAuth.sendPasswordResetEmail(email: email).then((value) {
        Customdialog.closeDialog(context);
        Customdialog.closeDialog(context);
        Customdialog.closeDialog(context);
        Customdialog().showInSnackBar("Please Check your email and Password", context);
      }).catchError((e){
        throw e;
      });
    }
    catch(e){
      Navigator.pop(context);
      Customdialog.showBox(context,e.toString());
    }
  }

}
