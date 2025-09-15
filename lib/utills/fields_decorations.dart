import 'package:flutter/material.dart';
import 'package:salesafe/resources/resources.dart';


var FocusBorder=OutlineInputBorder(
  borderSide: BorderSide(color: Resource.colors.themeColor),
  borderRadius: BorderRadius.circular(10),
);

var EnableBorder=OutlineInputBorder(
  borderRadius: BorderRadius.circular(10),
  borderSide: BorderSide(color: Colors.grey.withOpacity(0.5)),
);
var fieldBorder=OutlineInputBorder(
  borderRadius: BorderRadius.circular(10),
  borderSide: BorderSide(color: Colors.grey.withOpacity(0.5)),
);

var lable_style=TextStyle(
  color: Color(0XFF365394),
  fontWeight: FontWeight.bold,
  fontSize: 14,
);
var hint_style=TextStyle(
    color:Colors.grey,
      fontSize: 12,
      fontWeight: FontWeight.w500,
);