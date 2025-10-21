import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:whatsapp/Screens/homescreen/Toolbar/Calls.dart';
import 'package:whatsapp/Screens/homescreen/Toolbar/Chats.dart';
import 'package:whatsapp/Screens/homescreen/Toolbar/Status.dart';
import 'package:whatsapp/Screens/homescreen/Toolbar/camera.dart';
import 'package:whatsapp/Widgets/uihelper.dart';

class homescreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar:  AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          bottom: TabBar(tabs: [
            Icon(Icons.camera_alt),
            Tab(text: 'Chats',),
            Tab(text: 'Status',),
            Tab(text: 'Calls',)
          ],indicatorColor: Colors.white,),
          toolbarHeight: 100,
          backgroundColor: Color(0xFF008069),
          title: UiHelper.customText(text: "Whatsapp", height: 20,color: Colors.white),
          actions: [
               IconButton(onPressed: (){
                 showSearch(context: context, delegate: MySearchDelegate());

               }, icon: Image.asset('assets/images/Search.png')),

            PopupMenuButton(itemBuilder: (context){
              return [
                PopupMenuItem(child: UiHelper.customText(text: 'New group', height: 14)),
                PopupMenuItem(child: UiHelper.customText(text: 'Linked devices', height: 14)),
                PopupMenuItem(child: UiHelper.customText(text: 'Help', height: 14)),
                PopupMenuItem(child: UiHelper.customText(text: 'Settings', height: 14)),
              ];
            }),
          ],
        ),
        body: TabBarView(children: [
          Camerascreen(),
          Chatsscreen(),
          Statusscreen(),
          Callsscreen()
        ]),
      ),
    );
  }

}
// 1. Create a SearchDelegate
class MySearchDelegate extends SearchDelegate {
  List<String> data = ['Awais', 'wasif', 'Zain', 'Asim munir', 'Aurangzeb'];
  @override
  List<Widget>? buildActions(BuildContext context) => [
    IconButton(
      icon: Icon(Icons.clear),
      onPressed: () => query = '',
    ),
  ];

  @override
  Widget? buildLeading(BuildContext context) =>
      IconButton(
        icon: Icon(Icons.arrow_back),
        onPressed: () => close(context, null),
      );

  @override
  Widget buildResults(BuildContext context) {
    return Center(child: Text('You searched: $query'));
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return ListView(
      children: data
          .where((element) => element.toLowerCase().contains(query.toLowerCase()))
          .map((e) => ListTile(title: Text(e)))
          .toList(),
    );
  }
}

// 2. Use showSearch in IconButton
