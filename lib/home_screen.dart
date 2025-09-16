import 'package:contacts/contact_card.dart';
import 'package:contacts/custom_button.dart';
import 'package:contacts/custom_contact.dart';
import 'package:contacts/custom_text_field.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController? nameController = TextEditingController();
  TextEditingController? phoneController = TextEditingController();

  List<ContactCard> contacts = [
  ContactCard(visible: false),       /// index 0   1
  ContactCard(visible: false),       /// index 1   2
  ContactCard(visible: false),        /// index 2   3
  ];


  int counter = 0;
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    nameController!.dispose();
    phoneController!.dispose();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
         title: Text('Contacts Screen',
         style: TextStyle(fontSize: 25),),
         centerTitle: true,
       ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10,),
            CustomTextField(
              keyBordType: TextInputType.name,
              controller: nameController,
              text: 'Enter your name',
              iconData: Icons.edit,),
            CustomTextField(
              keyBordType: TextInputType.phone,
              controller: phoneController,
              text: 'Enter your phone number',
              iconData: Icons.call,),
            Row(
              children: [
                CustomButton(
                  text: 'Add',
                  color: Colors.blue,
                  onClick: (){
                    setState(() {
        
                    });
                    if(nameController!.text == '' && phoneController!.text == '' )
                      {
                        return;
                      }
                    if(nameController!.text == '' || phoneController!.text == '' )
                    {
                      return;
                    }
                    if(counter == 0){
                      contacts[0] = ContactCard(
                          visible: true,
                          name: nameController!.text,
                          phone: phoneController!.text,
                      );
                      counter++;
                    }else if(counter == 1){
                      contacts[1] = ContactCard(
                          visible: true,
                          name: nameController!.text,
                        phone: phoneController!.text,
                      );
                      counter++;
                    }else if(counter == 2){
                      contacts[2] = ContactCard(
                          visible: true,
                          name: nameController!.text,
                        phone: phoneController!.text,
                      );
                      counter = 3;
                    }
                    nameController!.clear();
                    phoneController!.clear();
                  },
                ),
                CustomButton(
                  text: 'Delete',
                  color: Colors.red,
                  onClick: (){
                    setState(() {

                    });
                    if(counter == 1){
                      contacts[0] = ContactCard(
                        visible: false,
                      );
                      counter--;
                    }else if(counter == 2){
                      contacts[1] = ContactCard(
                        visible: false,
                      );
                      counter--;
                    }else if(counter == 3){
                      contacts[2] = ContactCard(
                        visible: false,
                      );
                      counter--;
                    }
                  },
                ),
              ],
            ),
            CustomContact(contactCard: contacts[0]),
            CustomContact(contactCard: contacts[1]),
            CustomContact(contactCard: contacts[2]),
          ],
        ),
      ),
    );
  }
}
