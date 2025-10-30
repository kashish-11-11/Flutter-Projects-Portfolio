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
        Container(
margin: EdgeInsets.all(20),
decoration: BoxDecoration(
  border: Border.all(
    color: Colors.black26,
    width: 3,

  ),
),
          child: Text("Curasoul" , style: TextStyle( fontSize: 20, fontWeight: FontWeight.bold),


        )

        )
    );

  }
}

