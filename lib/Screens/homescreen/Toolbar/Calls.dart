import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:whatsapp/Widgets/uihelper.dart';

class Callsscreen extends StatelessWidget {
  var callcontent = [
    {
      'image':'https://pbs.twimg.com/media/FiT5VONaYAArzBr.png',
      'name':'Asim Munir',
      'time':'2:30pm',
    },
    {
      'image':'https://pbs.twimg.com/ext_tw_video_thumb/1921887783414616064/pu/img/uib-7Ma1abxj2-9h.jpg',
      'name':'Aurangzeb',
      'time':'2:00pm',
    }
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 20,),
          Row(
            children: [
              SizedBox(width: 29,),
              UiHelper.customText(text: 'Recents', height: 18)
            ],
          ),
          Expanded(child: ListView.builder(itemBuilder: (context,index){
            return ListTile(
              leading: CircleAvatar(
                radius: 25,
                backgroundImage: NetworkImage(callcontent[index]['image'].toString(),),
              ),
              title: UiHelper.customText(text: callcontent[index]['name'].toString(), height: 16),
              subtitle: UiHelper.customText(text: callcontent[index]['time'].toString(), height: 14),
            trailing: IconButton(onPressed: (){}, icon: Icon(Icons.call,color: Color(0XFF00A884),)),
            );
          },itemCount: callcontent.length,))
        ],
      ),
    );
  }
}