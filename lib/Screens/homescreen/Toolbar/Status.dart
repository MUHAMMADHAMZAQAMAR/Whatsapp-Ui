
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:whatsapp/Widgets/uihelper.dart';

class Statusscreen extends StatelessWidget {
  var statuscontent=[
    {
      'name':'Asim Munir',
      'time':'Today, 12:30 PM',
      'image':'https://pbs.twimg.com/media/FiT5VONaYAArzBr.png'
    },
    {
      'name':'Aurangzeb',
      'time':'Today, 11:15 AM',
      'image':'https://pbs.twimg.com/ext_tw_video_thumb/1921887783414616064/pu/img/uib-7Ma1abxj2-9h.jpg',}
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        SizedBox(height: 30,),
        Row(
          children: [SizedBox(width: 20,),
          UiHelper.customText(text: 'Status', height: 20,color: Colors.grey),
      ],),
        SizedBox(height: 20,),
        ListTile(
          leading: Padding(
            padding: const EdgeInsets.only(left: 5),
            child: Stack(
              children: [ CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage("https://cdn.vectorstock.com/i/500p/06/32/social-network-default-profile-picture-avatar-icon-vector-57120632.jpg"),
              ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: CircleAvatar(
                    radius: 12,
                    backgroundColor: Colors.green,
                    child: Center(child: Icon(Icons.add,color: Colors.white,size: 20,)),
                  ),
                ),
            ],
            ),
          ),
          title: UiHelper.customText(text: "My Status", height: 20),
          subtitle: UiHelper.customText(text: "Tap to view your Staus", height: 15),
          
        ),
        SizedBox(height: 20,),
        Padding(
          padding: const EdgeInsets.only(right: 20,left: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              UiHelper.customText(text: 'Recent updates', height: 15),
              Icon(Icons.arrow_drop_down,color: Color(0XFF5E5E5E),)
            ],
          ),
        ),
        SizedBox(height: 20,),
        Expanded(child: ListView.builder(itemBuilder: (context,index){
          return ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(statuscontent[index]['image'].toString()),
        ),
            title: UiHelper.customText(text: statuscontent[index]['name'].toString(), height: 16,fontweight: FontWeight.bold),
            subtitle: UiHelper.customText(text: statuscontent[index]['time'].toString(), height: 14),
          );
        },itemCount: statuscontent.length,
        )
        )
      ],
      ),
    );
  }
}