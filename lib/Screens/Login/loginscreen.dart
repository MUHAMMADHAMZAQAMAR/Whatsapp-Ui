import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:whatsapp/Screens/Login/otpscreen.dart';
import 'package:whatsapp/Widgets/uihelper.dart';


class loginscreen extends StatefulWidget{

  @override
  State<loginscreen> createState() => _loginscreenState();
}

class _loginscreenState extends State<loginscreen> {
  TextEditingController phonecontroller = TextEditingController();
  String selectedcountry = "Pakistan";

  List<String>countries = [
    "Pakistan",
    "India",
    "Afghanistan",
    "Bangladesh",
    "China",
    "United States",
    "United Kingdom",
    "Canada",
    "Australia",
    "Germany",
    "France",
    "Italy",
    "Spain",
    "Russia",
    "Japan",
    "South Korea",
    "Brazil",
    "Mexico",
    "Argentina",
    "South Africa",
    "Egypt",
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: UiHelper.customText(text: "Enter your phone number",
            height: 19,color: Color(0xFF00A884 ),fontweight: FontWeight.bold),
        elevation: 0,
      ),
body: Column(
   children: [ SizedBox(
     height: 30,
   ),
     Center(
     child: UiHelper.customText(text: 'WhatsApp will need to verify your phone', height: 14),
     ),
     SizedBox(
       height: 8,
     ),
     UiHelper.customText(text: "number. Carrier charges may apply.", height: 14),
     SizedBox(height: 8,),
     UiHelper.customText(text: " What’s my number?", height: 14,color: Color(0xFF00A884)),
     SizedBox(width: 200,height: 20,),
     // dart
     Padding(
       padding: const EdgeInsets.only(left: 60,right: 60,top: 20),
       child: DropdownButtonFormField(items: countries.map((String countries){
         return DropdownMenuItem(
         value: countries,
          child: Text(countries)
         );}).toList(),
           onChanged:(newvalue){
         setState(() {
           selectedcountry = newvalue!;
         });
           }, value:selectedcountry,decoration: InputDecoration(
           enabledBorder: UnderlineInputBorder(
             borderSide: BorderSide(color: Color(0xFF00A884)
             )
           ),
               focusedBorder: UnderlineInputBorder(
             borderSide: BorderSide(color: Color(0xFF00A884))
         ),
       ),
       ),
     ),
     SizedBox(height: 30,),
     Row(
       mainAxisAlignment: MainAxisAlignment.center,
       children: [
         SizedBox(
           width: 50,
           child: TextField(
             keyboardType: TextInputType.number,
             decoration: InputDecoration(
               hintText: "+92",
               border: UnderlineInputBorder(
                 borderSide:BorderSide(color: Color(0xFF00A884))
               ),
               focusedBorder: UnderlineInputBorder(
                 borderSide: BorderSide(color: Color(0xFF00A884))
               ),
               enabledBorder: UnderlineInputBorder(
                 borderSide: BorderSide(color: Color(0xFF00A884))
               )
             ),
           ),
         ),
          SizedBox(width: 10,),
         SizedBox(
           width: 220,
             child:TextField(
               keyboardType: TextInputType.number,
               controller: phonecontroller,
                decoration: InputDecoration(
                  hintText: "Phone Number",
                    border: UnderlineInputBorder(
                        borderSide:BorderSide(color: Color(0xFF00A884))
                    ),
                    focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFF00A884))
                    ),
                    enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFF00A884))
                    )
                ),

             ) )
       ],
     ),

   ],
),
      floatingActionButton: UiHelper.customButton(callback: (){
        login(phonecontroller.text.toString());
      }, buttonName: "NEXT"),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );

  }
login(String phonenumber){
    if(phonenumber.isEmpty){
       return ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter your phone number",),backgroundColor: Color(0xFF00A884),));
    }
    else{
      Navigator.push(context, MaterialPageRoute(builder: (context)=>OTPScreen(phonenumber: phonenumber,)),
      );
    }
}
}