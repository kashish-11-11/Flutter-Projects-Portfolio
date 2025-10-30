import 'dart:async';

import 'package:flutter/material.dart';




void main (){
  runApp(FlutterApp());
}
class FlutterApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "FlutterApp",
      debugShowCheckedModeBanner: false  ,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Homepg(),
    );
  }
}


class Homepg extends StatefulWidget {
  @override
  State<Homepg> createState() => _HomepgState();
}

class _HomepgState extends State<Homepg> with SingleTickerProviderStateMixin{
late Animation _animation ;
late AnimationController _animationController;
var listRadius = [100.0, 150.0, 200.0, 250.0 , 300.0, 350.0, 400.0];
  @override
  @override
  void initState() {

    super.initState();
    _animationController = AnimationController(vsync: this, duration: Duration(seconds: 4), lowerBound: 0.5);
_animation = Tween(begin: 0.0, end: 1.0).animate(_animationController);
_animationController.addListener((){
setState(() {

});
});
_animationController.forward();
  }
  Widget build(BuildContext context) {

    return Scaffold(
      appBar:  AppBar(
        title: Text("Hero animation,Listwheelscrollview,Tween "),
      ),
      body:
        Stack(
          alignment: Alignment.center,
          children: listRadius.map((radius)=>
Container(
  width: radius*_animation.value,
  height: radius*_animation.value,
  decoration: BoxDecoration(
  shape: BoxShape.circle,
  color: Colors.redAccent.withOpacity(1 - _animation.value),
),


),
          ).toList(),
        )

















    );

  }
}



