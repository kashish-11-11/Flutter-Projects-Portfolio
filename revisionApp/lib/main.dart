import 'package:flutter/material.dart';

void main() {
  runApp(FlutterApp());
}

class FlutterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "flutterApp",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Homepg(),
    );
  }
}

class Homepg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
var arrPersonNames = ["Mohit", "Jay", "Tiya", "Jashika"];

    return Scaffold(
        appBar: AppBar(
          title: Text("Homepage"),
        ),
        body:
SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  child: Row(
    children: [
      Container(
        margin: EdgeInsets.all(10),
        width: 70,
        height: 70,
        color: Colors.grey,
      ),
      Container(
        margin: EdgeInsets.all(10),
        width: 70,
        height: 70,
        color: Colors.grey,
      ),
      Container(
        margin: EdgeInsets.all(10),
        width: 70,
        height: 70,
        color: Colors.grey,
      ),
      Container(
        margin: EdgeInsets.all(10),
        width: 70,
        height: 70,
        color: Colors.grey,
      ),
      Container(
        margin: EdgeInsets.all(10),
        width: 70,
        height: 70,
        color: Colors.grey,
      ),
    ],
  ),
)
    );
  }
}
