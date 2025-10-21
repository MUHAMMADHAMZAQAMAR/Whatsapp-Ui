import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:whatsapp/Widgets/uihelper.dart';

class ContactPage extends StatelessWidget{
  var contactcontent = [
    {
      'image':'https://pbs.twimg.com/media/FiT5VONaYAArzBr.png',
      'name':'Asim Munir',
      'status':'cool'
    },
    {
      'image':'https://pbs.twimg.com/ext_tw_video_thumb/1921887783414616064/pu/img/uib-7Ma1abxj2-9h.jpg',
      'name':'Aurangzeb',
      'status':'cool'
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: UiHelper.customText(text: 'Select Contact', height: 16,color: Colors.white),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.search)),
          PopupMenuButton(itemBuilder: (context){
            return [
              PopupMenuItem(child: UiHelper.customText(text: 'Invite a friend', height: 14)),
              PopupMenuItem(child: UiHelper.customText(text: 'Contacts', height: 14)),
              PopupMenuItem(child: UiHelper.customText(text: 'Refresh', height: 14)),
              PopupMenuItem(child: UiHelper.customText(text: 'Help', height: 14)),
            ];
          }),


        ],
      ),
      body: ListView.builder(itemBuilder: (context,index){
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(contactcontent[index]['image'].toString()),
          ),
          title: UiHelper.customText(text: contactcontent[index]['name'].toString(), height: 16,fontweight: FontWeight.bold,color: Color(0XFF000000)),
          subtitle: UiHelper.customText(text: contactcontent[index]['status'].toString(), height: 14),
        );
      },itemCount: contactcontent.length,),
    );
  }
}