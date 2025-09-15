
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salesafe/customWidgets/mytext.dart';
import 'package:salesafe/resources/resources.dart';
Widget popUpMenuButton(VoidCallback onTapDelete,String text,IconData icon) {
  return Container(
    width: 30,
    height: 30,
    margin: EdgeInsets.only(top: Get.width * 0.01, right: Get.width * 0.02),
    decoration: BoxDecoration(
        color: Resource.colors.whiteColor.withOpacity(.40),
        borderRadius: BorderRadius.circular(7)),
    child: PopupMenuButton(
      color: Resource.colors.whiteColor,
      elevation: 4,
      padding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      itemBuilder: (context) => [
        // PopupMenuItem(
        //     height: 0,
        //     child: PopupMenuDivider(height: 0,)),
        PopupMenuItem(
          padding: const EdgeInsets.only(left: 5,right: 5,),
          height: 1,
          value: 1,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Icon(
                icon,
                color: Resource.colors.themeColor,
                size: 17,
              ),
             SizedBox(width: 5,),
              MyText(text: text,fontSize: Get.width*0.03,fontWeight: FontWeight.w500,textcolor: Resource.colors.blackColor),

            ],
          ),
        ),

      ],
      onSelected: (val) async {
        onTapDelete();
      },
      offset: const Offset(5, 35),
      icon: const Icon(Icons.more_vert),
    ),
  );
}