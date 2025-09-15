import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../resources/resources.dart';


class MyTextField extends StatefulWidget {
  String? hintText;
  bool? eye;
  int? maxLines;
  bool show;
  Icon? icon;
  TextEditingController? controller;
  String? Function(String?)? validator;
  TextInputType? textInputType;
  MyTextField(
      {Key? key,
      required this.show,
      this.maxLines,
      this.hintText,
      this.eye,
      this.controller,
      this.validator,
      this.icon,
        this.textInputType,
      })
      : super(key: key);

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  @override
  Widget build(BuildContext context) {
    var appSize = MediaQuery.of(context).size;

    return Padding(
      padding: EdgeInsets.only(
          left: appSize.width * 0.01, right: appSize.width * 0.01),
      child: TextFormField(
        validator: widget.validator,
        controller: widget.controller,
        obscureText: widget.show,
        keyboardType: widget.textInputType,
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
            fillColor: const Color(0XFFEFF2F1),
            filled: true,
            hintStyle: TextStyle(color: Colors.black.withOpacity(.70)),
            border: OutlineInputBorder(
              borderSide: BorderSide(
                  color: Color(0XFFEFF2F1).withOpacity(.20), width: 0.5),
              borderRadius: BorderRadius.circular(10.0),
            ),
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: Color(0XFFEFF2F1).withOpacity(.40), width: 1),
                borderRadius: BorderRadius.circular(10.0)),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Resource.colors.blueColor, width: 1),
                borderRadius: BorderRadius.circular(10.0)),
            hintText: widget.hintText ?? "",
            prefixIcon: widget.icon,
            suffixIcon: widget.eye == null
                ? null
                : IconButton(
                    onPressed: () {
                      setState(() {
                        widget.show = !widget.show;
                      });
                    },
                    icon: widget.show
                        ? Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: SvgPicture.asset(
                              Resource.images.hideIcon,
                              height: 22,
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: SvgPicture.asset(
                              Resource.images.showIcon,
                              height: 18,
                            ),
                          ))),
      ),
    );
  }
}
class SimpleTextField extends StatefulWidget {
  const SimpleTextField({
    Key? key,
    this.formate,
    this.read,
    this.hint,
    this.label,
    this.error = "Required Field",
    this.validator,
    this.prefixIcon,
    this.focus,
    this.valid,
    this.keyboardType,
    this.floatLabel = false,
    this.textEditingController,
    this.function,
    this.optional = false,
    this.onFieldSubmitted,
    this.suffixIcon = false,

    /// TODO: Remove this.
    BuildContext? context,
    this.onTap,
  }) : super(key: key);
  final read;
  final formate;
  final String? hint;
  final String? label;
  final String? error;
  final IconData? prefixIcon;
  final bool floatLabel;
  final bool? suffixIcon;
  final VoidCallback? onTap;
  final Function? function;
  final FocusNode? focus;
  final String? valid;
  final bool? optional;
  final TextInputType? keyboardType;
  final FormFieldValidator<String?>? validator;
  final TextEditingController? textEditingController;
  final Function(String)? onFieldSubmitted;
  @override
  State<SimpleTextField> createState() => _SimpleTextFieldState();
}

class _SimpleTextFieldState extends State<SimpleTextField> {
  final focusNode = FocusNode();

  @override
  void initState() {
    if (widget.optional == false) {
      focusNode.addListener(() async {
        if (!focusNode.hasFocus) {}
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: widget.onTap,
      onFieldSubmitted: widget.onFieldSubmitted,
      keyboardType: widget.keyboardType,
      validator: widget.validator,
      inputFormatters: widget.formate,
      // obscureText: obscure,
      controller: widget.textEditingController,
      focusNode: focusNode,
      onChanged: (val) {},
      autovalidateMode: AutovalidateMode.onUserInteraction,
      scrollPadding: const EdgeInsets.all(100),
      readOnly: widget.read,
      style: TextStyle(
          color: Resource.colors.blackColor,
          fontSize: 14.5,
          fontWeight: FontWeight.w500,
          fontFamily: "InterRegular"),
      decoration: InputDecoration(
        fillColor: Color(0xffF2F2F2),
        contentPadding: const EdgeInsets.all(15),
        border: InputBorder.none,
        hintText: widget.hint,

        hintStyle: TextStyle(
            color: Colors.grey,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            fontFamily: "InterRegular"),
        labelStyle: TextStyle(
            color: Colors.black, fontSize: 14, fontWeight: FontWeight.w500),
        floatingLabelBehavior: widget.floatLabel
            ? FloatingLabelBehavior.always
            : FloatingLabelBehavior.auto,
        labelText: widget.label,

        suffixIcon: widget.suffixIcon == true
            ? Icon(Icons.arrow_drop_down_rounded)
            : SizedBox(),
        // suffixIcon: suffix,
      ),

      cursorColor: Colors.grey,
    );
  }
}
