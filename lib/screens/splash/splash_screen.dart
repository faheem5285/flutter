import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:salesafe/screens/bottombar/bottombarscreen.dart';


import '../../resources/resources.dart';
import '../../utills/constants.dart';
import '../auth/signin_screen.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    firebaseAuth.authStateChanges().listen((User? user) {
      if (user == null) {
        Future.delayed(const Duration(seconds: 2)).then((value) => Navigator.push(context,
            MaterialPageRoute(builder: (_)=>SignInScreen())));
      } else {
        Future.delayed(const Duration(seconds: 2)).then((value) => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_)=>BottombarScreen()), (route) => false)) ;
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Resource.colors.whiteColor,
      body: SafeArea(
        child: Center(
          child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(Resource.images.logoGiff)),
        )
      ),
    );
  }
}
