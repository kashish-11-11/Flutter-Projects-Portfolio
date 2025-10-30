import 'package:flutter/material.dart';
import "package:intl/intl.dart";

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
    var time = DateTime.now();
    return Scaffold(
      appBar: AppBar(
        title: Text("HomePage"),
      ),
      //Date time Format
      body:
Center(child: Text("Current time : ${DateFormat("Hms").format(time)}" , style: TextStyle(fontSize: 40,
    fontWeight: FontWeight.bold
))),



      // Date time
      // Center(
      //   child: Container(
      //     height: 700,
      //     width: 300,
      //     child: Column(
      //       mainAxisAlignment: MainAxisAlignment.center,
      //       children: [
      //         Card(
      //           shadowColor: Colors.lightBlueAccent,
      //             elevation: 7,
      //             child: Text("Current time: ${time.hour}", style: TextStyle(fontSize: 30))),
      //
      //
      //       ],
      //     ),
      //   ),
      // ),
    );
  }
}
