import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import 'mytext.dart';

class CustomListItem extends StatelessWidget {
  final String imagePath;
  final String title;
  VoidCallback onPressed;

  CustomListItem({
    required this.imagePath,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(left: Get.width * 0.04, right: Get.width * 0.04, top: Get.height * 0.02),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SvgPicture.asset(imagePath),
                  SizedBox(width: Get.width * 0.04),
                  MyText(
                    text: title,
                    fontWeight: FontWeight.w500,
                    fontSize: Get.width * 0.037,
                    textcolor: Colors.black,
                  ),
                ],
              ),
              GestureDetector(
                onTap: onPressed,
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 20,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: Get.height*0.015,),
        Divider(
          thickness: 1,
        )
      ],
    );
  }
}
