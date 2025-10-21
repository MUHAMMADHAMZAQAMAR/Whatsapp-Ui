import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:whatsapp/Screens/homescreen/homescreem.dart';
import 'package:whatsapp/Widgets/uihelper.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ProfileScreen extends StatefulWidget {
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File ? pickedImage;
  @override
  Widget build(BuildContext context) {
    TextEditingController namecontroller = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: UiHelper.customText(
          text: "Profile info",
          height: 19,
          color: Color(0xFF00A884),
          fontweight: FontWeight.bold,
        ),
        elevation: 0,
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 30),
            UiHelper.customText(
              text: 'Please provide your name and an optional’',
              height: 14,
            ),
            SizedBox(height: 8),
            UiHelper.customText(text: 'profile photo', height: 14),
            SizedBox(height: 30),
            GestureDetector(
              onTap: (){
                _openBottom(context);
              },
              child: pickedImage==null?CircleAvatar(
                radius: 104,
                backgroundColor: Color(0xFFD9D9D9),
                child: Image.asset(
                  'assets/images/photo-camera 1.png',
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ):CircleAvatar(
                radius: 104,
                backgroundImage: FileImage(pickedImage!),
              )
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 300,
                  child: TextField(
                    keyboardType: TextInputType.name,
                    controller: namecontroller,
                    decoration: InputDecoration(
                      hintText: 'Type your name bro',
                      hintStyle: TextStyle(
                        color: Color(0xFF5E5E5E),
                        fontFamily: 'Regular',
                        fontSize: 16,
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFF05AA82)),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFF05AA82)),
                      ),
                      border: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFF05AA82)),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10,),
                Image.asset('assets/images/happy-face 1.png'),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: UiHelper.customButton(callback: (){
        Name(namecontroller.text.toString());
      }, buttonName: 'Next'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  _openBottom(BuildContext context){
    return showModalBottomSheet(context: context, builder: (BuildContext context){
      return Container(
        width: 200,
        height: 200,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
            IconButton(onPressed: (){
              _pickImage(ImageSource.camera);
            }, icon: Icon(Icons.camera_alt,size: 50,color: Colors.grey,),),
            IconButton(onPressed: (){
              _pickImage(ImageSource.gallery);
            }, icon: Icon(Icons.image,size: 50,color: Colors.grey,),)
            ],
            )
          ],
        ),
      );
    });
  }

  _pickImage(ImageSource imagesourse)async{
    try{
      final photo = await ImagePicker().pickImage(source: imagesourse);
      if(photo==null) return;
      final tempimage = File(photo.path);
      setState(() {
        pickedImage = tempimage;
      });
    }
catch(ex){
      return ScaffoldMessenger(child: SnackBar(content: Text(ex.toString()),
          backgroundColor: Color(0XFF00A884)
      )
      );
}
  }
  Name(String name){
    if(name.isEmpty){
      return ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("Please enter your phone number",),backgroundColor: Color(0xFF00A884),));
    }
    else{
      Navigator.push(context, MaterialPageRoute(builder: (context)=>homescreen()));
    }
  }

}
