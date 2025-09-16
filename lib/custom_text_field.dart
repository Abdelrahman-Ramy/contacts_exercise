import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  String text;
  IconData iconData;
  TextEditingController? controller;
  TextInputType keyBordType;
  CustomTextField({
    required this.text,
    required this.iconData,
    required this.controller,
    required this.keyBordType
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 15,
        horizontal: 15,
      ),
      child: TextFormField(
        keyboardType: widget.keyBordType,
        controller: widget.controller,
        decoration: InputDecoration(
          fillColor: Colors.white,
          filled: true,
          hintText: widget.text,
          hintStyle: const TextStyle(
            fontSize: 18
          ),
          suffixIcon: Icon(
            widget.iconData,
            color: Colors.blue,
            size: 25,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color:  Colors.transparent ),
            borderRadius: BorderRadius.circular(30),),
          disabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color:  Colors.transparent ),
            borderRadius: BorderRadius.circular(30),),
          border: OutlineInputBorder(
            borderSide: const BorderSide(color:  Colors.transparent ),
            borderRadius: BorderRadius.circular(30),),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color:  Colors.blue ),
            borderRadius: BorderRadius.circular(30),),
        ),

      ),
    );
  }
}
