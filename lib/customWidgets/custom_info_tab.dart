import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'mytext.dart';

class CustomInfoItem extends StatelessWidget {

  final String title;
final String name;

  CustomInfoItem({
required this.name,
    required this.title,

  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: Get.width * 0.04, right: Get.width * 0.04, top: Get.height * 0.02),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText(
                text: name,
                fontWeight: FontWeight.w400,
                fontSize: Get.width * 0.035,
                textcolor: Colors.grey,
              ),
              SizedBox(height: 4,),
              MyText(
                text: title,
                fontWeight: FontWeight.w500,
                fontSize: Get.width * 0.037,
                textcolor: Colors.black,
              ),

            ],
          ),
        ),
        SizedBox(height: Get.height*0.006,),
        Divider(
          thickness: 1,
        )
      ],
    );
  }
}
