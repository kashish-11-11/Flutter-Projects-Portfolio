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

class _HomepgState extends State<Homepg> {
var isfirst = true;
@override

  void reload(){
  setState(() {
    if(isfirst == true)
    isfirst = false;
    else
      isfirst = true;
  });
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar:  AppBar(
        title: Text("Animated Opacity and crossfade"),
      ),
      body:
      //CROSS FADE
      // by using timer
// Center(
//   child: AnimatedCrossFade(
//       firstChild:
//       Container(
//           height: 300,
//           width: 300,
//           color: Colors.greenAccent,
//
//       ),
//       secondChild:
//      Image.asset("assets/images/animegirl.jpg",  height: 300,
//           width: 300,),
//
//       crossFadeState: isfirst ? CrossFadeState.showFirst : CrossFadeState.showSecond,
//
//       duration: Duration(seconds: 2)),
// ),


    // by using an elevated btn
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          AnimatedCrossFade(
        firstChild:
        Container(
            height: 300,
            width: 300,
            color: Colors.greenAccent,

        ),
        secondChild:
             Image.asset("assets/images/animegirl.jpg",  height: 300,
            width: 300,),
            duration: Duration(seconds:2),
            crossFadeState: isfirst ? CrossFadeState.showFirst : CrossFadeState.showSecond,
          ),
            ElevatedButton(onPressed: (){

          reload();

            },
          child : Text("Fade"),


            ),
          ],
        ),
      )










             // ANIMATED OPACITY
// Center(
//   child: Column(
//     mainAxisAlignment: MainAxisAlignment.center,
//     children: [
//     AnimatedOpacity(opacity: myopactiy, duration: Duration(seconds: 1),
//     child: Container(
//       height: 200,
//       width: 300,
//       color: Colors.greenAccent,
//     ),
//     ),
//       ElevatedButton(onPressed: (){
//         setState(() {
//         if(isvisible == true){
//           myopactiy = 0.0;
//           isvisible = false;
//         }
//         else{
//           myopactiy = 1.0;
//           isvisible = true;
//         }
//
//
//         });
//
//       },
//           child: Text("Close"),),
//   ],),
// )





    );

  }
}



