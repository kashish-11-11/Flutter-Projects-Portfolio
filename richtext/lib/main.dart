import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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


class Homepg extends StatelessWidget{

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("HomePage"),
      ),

      body:
        Container(
          height: double.infinity,
          width: double.infinity,
          color: Colors.yellow,
          child: Stack(
            children: [
Positioned(
  bottom:20 ,
  right: 20,
  child: Container(
    height: 150,
    width: 150,
    color: Colors.indigo,
  ),
)
            ],
          ),
        )













// Center(
//   child: Row(
//     mainAxisAlignment: MainAxisAlignment.center,
//     children: [
//                         //FONT AWESOME ICONS
//     FaIcon(FontAwesomeIcons.amazon, size: 100),
//                         //ICON WIDGET
//     Icon(Icons.access_alarms_rounded , size: 100,
//         color: Colors.black),
//
//   ],),
// )
                               
     





                                //RICH TEXT
// RichText(
//   text: TextSpan(
//     style: TextStyle(
//       fontSize: 30,
//     color: Colors.grey,
//     ),
//
//
//   children: <TextSpan> [
// TextSpan(text: "Hello"),
//     TextSpan(text: "World!!!", style: TextStyle(fontSize: 60, color: Colors.blue)),
//   ]
//
// ),
// ),




    );
  }
}


