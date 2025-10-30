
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
        Stack(
          children: [
            Container(
              height: 300,
              width: 300,
              color: Colors.lightGreenAccent,
            ),
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                height: 300,
                width: 300,
                color: Colors.black,
              ),
            ),
          ],
        )


    );
  }
}


