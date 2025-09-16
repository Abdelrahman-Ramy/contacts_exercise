import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final Color color;
  final Function() onClick;
   CustomButton({
    required this.text,
    required this.color,
    required this.onClick
});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 50,
        margin: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 10
        ),
        child: ElevatedButton(
           style: ElevatedButton.styleFrom(
             shape: RoundedRectangleBorder(
               borderRadius: BorderRadius.circular(20)
             ),
             backgroundColor: color,
           ),
            onPressed: onClick,
            child: Text(text,style: TextStyle(
              fontSize: 22, color: Colors.black
            ),)),
      ),
    );
  }
}
