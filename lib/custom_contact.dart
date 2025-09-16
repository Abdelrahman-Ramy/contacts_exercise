import 'package:contacts/contact_card.dart';
import 'package:flutter/material.dart';

class CustomContact extends StatelessWidget {
  final ContactCard contactCard;

  CustomContact({
    required this.contactCard,
});
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: contactCard.visible,
      child: SizedBox(
        width: double.infinity,
        height: 140,
        child: Card(
          semanticContainer: true,
          borderOnForeground: true,

          color: Colors.white,
          margin: EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 10
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30)
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Name: ${contactCard.name}', style: TextStyle(fontSize: 25, ),),
                Text('Phone: ${contactCard.phone}',style: TextStyle(fontSize: 25),),
              ],
            ),
          ),

        ),
      ),
    );
  }
}
