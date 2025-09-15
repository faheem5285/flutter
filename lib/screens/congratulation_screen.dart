
import 'package:flutter/material.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:salesafe/screens/bottombar/bottombarscreen.dart';

class CongratulationScreen extends StatefulWidget {
  const CongratulationScreen({Key? key}) : super(key: key);

  @override
  _CongratulationScreenState createState() => _CongratulationScreenState();
}

class _CongratulationScreenState extends State<CongratulationScreen> {
  @override
  Widget build(BuildContext context) {
    var appSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Column(
        children: [
          Container(
            height: appSize.height,
            width: appSize.width,
            color: Resource.colors.themeColor,
            child: Column(
              children: [
                SizedBox(height: appSize.height*0.25,),
Icon(Icons.check_circle,color: Colors.white,size: appSize.width*0.38,),
                GestureDetector(
                  onTap: (){
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                            builder: (context) => BottombarScreen(

                            )),
                            (route) => false);
                  },
                  child: Container(
                    margin: EdgeInsets.only(top: appSize.height*0.12),
                    height: appSize.height*0.065,
                    width: appSize.width*0.6,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30)
                    ),
                    child: Text( "Back to home",style: TextStyle(
                      fontWeight: FontWeight.bold,color: Resource.colors.themeColor,
                    ),),
                  ),
                ),
                SizedBox(height: appSize.height*0.07,),


              ],
            ),
          )
        ],
      ),
    );
  }
}
