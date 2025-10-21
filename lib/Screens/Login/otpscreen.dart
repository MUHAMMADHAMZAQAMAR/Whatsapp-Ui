import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:whatsapp/Widgets/uihelper.dart';
import 'package:whatsapp/Screens/Login/loginscreen.dart';
import 'package:whatsapp/Screens/profile/profilescreen.dart';


class OTPScreen extends StatelessWidget{
  final String phonenumber;
  OTPScreen({required this.phonenumber});
  TextEditingController op1=TextEditingController();
  TextEditingController op2=TextEditingController();
  TextEditingController op3=TextEditingController();
  TextEditingController op4=TextEditingController();
  TextEditingController op5=TextEditingController();
  TextEditingController op6=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: UiHelper.customText(text: "Verifying your number",
            height: 19,color: Color(0xFF00A884 ),fontweight: FontWeight.bold),
        elevation: 0,
      ),
      body: Column(
        children: [ SizedBox(
          height: 30,
        ),
          Center(
            child: UiHelper.customText(text: 'You’ve tried to register +92${phonenumber}', height: 14),
          ),
          SizedBox(
            height: 8,
          ),
          UiHelper.customText(text: "recently. Wait before requesting an sms or a call.", height: 14),
          SizedBox(height: 8,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [UiHelper.customText(text: "with your code.", height: 14),
            UiHelper.customText(text: " Wrong number?", height: 14,color: Color(0xFF00A884)
            )
          ],
          ),
          SizedBox(height: 50,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              UiHelper.CustomContainer(op1),

              UiHelper.CustomContainer(op2),

              UiHelper.CustomContainer(op3),

              UiHelper.CustomContainer(op4),

              UiHelper.CustomContainer(op5),

              UiHelper.CustomContainer(op6),
            ],
          ),
          SizedBox(height: 30,),
          UiHelper.customText(text: "Didn’t receive code?", height: 14,color: Color(0xFF00A884),
          ),
        ],

      ),
      floatingActionButton: UiHelper.customButton(callback: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfileScreen()));

      }, buttonName: "NEXT"),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

}