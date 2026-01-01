import 'package:flutter/material.dart';
import 'package:midterm/Products_Lists.dart';
import 'package:midterm/logIn_Secreen.dart';
import 'package:midterm/Contact_Us.dart';



void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
       routes: {
        "/home":(ctx)=>ProductsLists(),
        "/Contact us":(ctx)=>ContactUsScreen(),

       },

      theme: ThemeData(
        useMaterial3: false,

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:LogIn(),
    );
  }
}

