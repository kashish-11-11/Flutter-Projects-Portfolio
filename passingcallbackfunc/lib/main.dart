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
  void printingfunc() {
    print("Clicked!!!");
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar: AppBar(
          title: Text("HomePage"),
        ),
        //Date time Format
        body:
// ElevatedButton(
//
// child: Text("Click me"),
//   onPressed: printingfunc,
// ),



    );
  }
}
