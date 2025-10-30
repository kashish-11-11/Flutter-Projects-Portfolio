import 'package:flutter/material.dart';

void main (){
  runApp(FlutterApp());
}
class FlutterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "flutterApp",
      debugShowCheckedModeBanner: false ,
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
        title: Text("Homepage"),

      ),
      body:
      Column(children: [
        Expanded(
          child: Container(
            height: 100,

            color: Colors.yellow,
          ),
        ),
        Container(
          height: 100,

          color: Colors.black,
        ),
        Container(

          height: 100,

          color: Colors.orangeAccent,
        ),
        Container(
          height: 100,

          color: Colors.blue,
        ),
      ],
      )


    );

  }
}

