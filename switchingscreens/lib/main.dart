import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:switchingscreens/Intropg.dart';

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
      home: IntroPg(),
    );
  }
}


class Homepg extends StatefulWidget {
  @override
  State<Homepg> createState() => _HomepgState();
}

class _HomepgState extends State<Homepg> {
   @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:  AppBar(
          title: Text("Switching Screens"),
        ),
        body:
Text("U r on next pg now"),

    );

  }
}



