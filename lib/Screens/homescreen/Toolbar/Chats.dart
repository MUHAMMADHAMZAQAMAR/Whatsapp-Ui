
import 'package:flutter/material.dart';
import 'package:whatsapp/Screens/homescreen/Toolbar/Contact_Page.dart';
import 'package:whatsapp/Widgets/uihelper.dart';

class Chatsscreen extends StatelessWidget {
  var arrcontent = [
    {
'image':'https://pbs.twimg.com/media/FiT5VONaYAArzBr.png',
 'name':'Asim Munir',
      'lastmsg':'Afganistan under attack',
      'time':'2:30pm',
      'msg':'1'
    },
    {
      'image':'https://pbs.twimg.com/ext_tw_video_thumb/1921887783414616064/pu/img/uib-7Ma1abxj2-9h.jpg',
      'name':'Aurangzeb',
      'lastmsg':'Afganistan under attack',
      'time':'2:00pm',
      'msg':'2'
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 5,),
          Expanded(
        child: ListView.builder(itemBuilder: (context,index){

          return ListTile(
            dense: true,
            leading: CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(arrcontent[index]['image'].toString()),
            ),
            title: UiHelper.customText(text: arrcontent[index]['name'].toString(), height: 14,fontweight: FontWeight.bold),
            subtitle: UiHelper.customText(text: arrcontent[index]['lastmsg'].toString(), height: 13,color: Color(0xff889095)),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UiHelper.customText(text: arrcontent[index]['time'].toString(), height: 12,color: Color(0xff026500)),
                SizedBox(height: 5,),
                CircleAvatar(
                  radius: 9,
                  backgroundColor: Color(0xff036A01),
                  child: UiHelper.customText(text: arrcontent[index]['msg'].toString(), height: 11,color: Colors.white),
                )
              ],
            ),
          );
        },itemCount: arrcontent.length,),
          )
        ],
      ),
      floatingActionButton: GestureDetector(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>ContactPage()));
        },
        child: CircleAvatar(
          radius: 30,
          backgroundColor: Color(0xff008665),
          child: Image.asset('assets/images/msgsmall.png'),
        ),
      ),
    );
  }
}