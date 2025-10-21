import 'package:flutter/material.dart';

class UiHelper {
  static customButton({required VoidCallback callback, required String buttonName}) {
    return SizedBox(
      height: 35,
     width: 300,
      child: ElevatedButton(onPressed: (){
        callback();
      },style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40),
        ),
      ),
          child: Text(buttonName,style: TextStyle(fontSize: 14,color: Colors.white),
          )
      ),
    );
  }
  static customText({required String text,
    required double height,
    Color ?color,
  FontWeight ?fontweight
  }) {
    return Text(
      text,style:
    TextStyle(
        fontSize: height,
        color:color??Color(0xFF5E5E5E),
      fontWeight: fontweight
     ),
    );
  }
  static CustomContainer(TextEditingController controller){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
      width: 40,
      height: 40,
        decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Color(0xFFD9D9D9),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            keyboardType: TextInputType.number,
            controller: controller,
            decoration: InputDecoration(
              border: InputBorder.none,
            ),
          ),
        ),
      ),
    );
}
}

