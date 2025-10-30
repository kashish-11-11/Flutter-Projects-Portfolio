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



  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar:  AppBar(
        title: Text("Gradient usuage"),
      ),
      body:
Container(

  decoration: BoxDecoration(
                  //LINEAR GRADIENT
    // gradient: LinearGradient(colors: [
    //   Colors.purpleAccent,
    //   Colors.pink,
    // ],
    //     begin: FractionalOffset(0.5, 0 ),
    // end: FractionalOffset(0.5,1),
    //   stops: [0.7, 1],
    // ),
                  //RADIAL GRADIENT
    
   gradient: RadialGradient(colors: [
     Colors.greenAccent,
     Colors.teal,
   ],
   center: Alignment.topCenter,

   ),


  ),
  child: Center(child: Text("Welcome!!!", style: TextStyle(fontSize: 30),)),
)
    );

  }
}



