import 'package:flutter/material.dart';
import 'package:whatsapp/Screens/Login/loginscreen.dart';
import 'package:whatsapp/Widgets/uihelper.dart';

class onboardingscreen extends StatelessWidget{
  const onboardingscreen({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/image 1.png'),
          SizedBox(height: 20,),
          UiHelper.customText(text: "Welcome to Whatsapp", height: 20,
            color: Color(0xFF000000),),
          SizedBox(height: 20,),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          UiHelper.customText(text: 'Read our ', height: 14),
          UiHelper.customText(text: 'Privacy Policy.', height: 14,color: Color(0xFF0C42CC)),
          UiHelper.customText(text: ' Tap “Agree and continue” ', height: 14,),
        ]
      ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              UiHelper.customText(text: 'to accept the', height: 14,),
              UiHelper.customText(text: "Teams of Service.", height: 14,color: Color(0xFF0C42CC)),

            ]
          ),
        ],
      ),
      floatingActionButton: UiHelper.customButton(callback: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>loginscreen()
        ),
        );
      },
          buttonName: 'AGREE AND CONTINUE'),
        floatingActionButtonLocation:FloatingActionButtonLocation.centerFloat
    );
  }
}