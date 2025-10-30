
import 'package:flutter/material.dart';


void main (){
  runApp(FlutterApp());
}
class FlutterApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "flutterApp",
      debugShowCheckedModeBanner: false  ,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Homepg(),
    );
  }
}


class Homepg extends StatelessWidget {

var arrNames = [
  {
    "name": "Jay",
    "mobNo": "78",
    "unread": "2"
  },
  {
    "name": "Murmi",
    "mobNo": "89",
    "unread": "5"
  },
  {
    "name": "Jay",
    "mobNo": "46",
    "unread": "1"
  },
  {
    "name": "Kalki",
    "mobNo": "42",
    "unread": "0"
  },


];
//  var arrNames = ["Kanil", "Humi", "Lolio", "Jiou", "Tekani"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        title: Text("Mapping List To Widgets"),
      ),
      body:

        ListView(
          children: arrNames.map((value) =>
            ListTile(
leading: Icon(Icons.account_circle),
              title: Text(value["name"].toString()),
subtitle: Text(value["mobNo"].toString()),
              trailing: CircleAvatar(
                backgroundColor: Colors.greenAccent,

                  child: Text(value["unread"].toString())),
            ),

          ).toList(),
        ),














// ListView(
//   children: arrNames.map((value){
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Container(
//       width: 300,
//
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.all(Radius.circular(30)),
//             color: Color(0xB98B7EFF),
//           ),
//
//           child: Center(child: Padding(
//             padding: const EdgeInsets.all(2.0),
//             child: Text(value, style: TextStyle(fontSize: 20),),
//           )),
//         ),
//       ),
//     );
//   }).toList()
// ),
    );

  }
}



