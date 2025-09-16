import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
      theme: ThemeData(
        useMaterial3: false,
      ),
    );
  }
}





// cd C:\Users\MMM\AppData\Local\Android\Sdk\emulator
// .\emulator.exe -avd Medium_Phone_API_31
