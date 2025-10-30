import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:splashscreens/main.dart';

class splashScreen extends StatefulWidget{
  @override
  State<splashScreen> createState() => _splashScreenState();
}

class _splashScreenState extends State<splashScreen> {
  @override
  void initState() {

    super.initState();
    Timer(Duration(seconds: 6), () {
Navigator.pushReplacement(context,MaterialPageRoute(builder: (context){
  return Homepg();
}),
);
    });

  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:
        Container(

          color: Colors.lightBlueAccent,
          child: Center(
            child: Container(

                child: Text("CuraSoul", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),)),
          ),
        )
    );
  }
}