import 'package:flutter/material.dart';
import 'package:whatsapp/Screens/Login/loginscreen.dart';
import 'package:whatsapp/Screens/Login/otpscreen.dart';
import 'package:whatsapp/Screens/Splashscreen/splashscreen.dart';
import 'package:whatsapp/Screens/homescreen/homescreem.dart';
import 'package:whatsapp/Screens/profile/profilescreen.dart';
import 'package:image_picker/image_picker.dart';


void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Whatsapp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF00A884)),
        useMaterial3: false,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Regular',),
      home: SplashScreen(),
    );
  }
}
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Whatsapp"),
      ),
      body: Center(

      ),
    );
  }
}
