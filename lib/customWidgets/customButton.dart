import 'package:flutter/material.dart';


class AppButton extends StatelessWidget {
  String? text;
  VoidCallback onPressed;
  Color? color;
  double? width;
  double? borderRadius;
  double? height;
  FontWeight? fontWeight;
  double? fontSize;
  Color? textColor;
  Color? borderColor;
  AppButton(
      {Key? key,
      this.text,
      required this.onPressed,
      required this.color,
      required this.width,
      this.borderRadius,
      this.height,
      this.fontWeight,
      this.fontSize,
      this.textColor,
      this.borderColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    var Size = MediaQuery.of(context).size;
    return InkWell(
      onTap: onPressed,
      child: Container(
        height: height ?? Size.height * 0.064,
        width: width ?? Size.width,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color,
          border:
              Border.all(color: borderColor ?? Colors.transparent, width: 1.2),
          borderRadius: BorderRadius.circular(borderRadius ?? 10.0),
        ),
        child: Text(
          text ?? "",
          style: TextStyle(
              color: textColor,
              fontSize: Size.width > 500
                  ? Size.width * 0.03
                  : fontSize ?? Size.width * 0.035,
              fontWeight: fontWeight,
              fontFamily: "InterSemiBold"),
        ),
      ),
    );
  }
}
